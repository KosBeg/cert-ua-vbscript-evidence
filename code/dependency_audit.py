"""Verify the loaded assemblies and arithmetic outputs on archived authentic divisions."""

import argparse
from collections import Counter
import csv
from decimal import Decimal
from fractions import Fraction
import hashlib
import json
from pathlib import Path
import struct
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from allowlist import check_expression


VERSIONS = {'1.0.0': 'legacy_', '1.2.1.1': ''}


def read_csv(path):
    with path.open(encoding='utf-8', newline='') as stream:
        return list(csv.DictReader(stream))


def read_json(path):
    return json.loads(path.read_text(encoding='utf-8'))


def work_for(root):
    corpus = {r['site_id']: r for r in read_csv(root / 'scalar/positions.csv')}
    observations = read_csv(root / 'serialization-audit/authentic-divisions.csv')
    queries = []
    for row in observations:
        pos = corpus[row['site']]
        value = pos['expr']
        if pos['kind'] != 'chr_arg' or '/' not in value or hashlib.sha256(value.encode('ascii')).hexdigest() != pos['span_sha256']:
            raise ValueError('archive does not identify the authenticated division')
        check_expression(value, 'numeric')
        queries.append({'key': pos['site_id'], 'text': value, 'mode': 'visitor'})
    if len(queries) != 54 or len({q['key'] for q in queries}) != len(queries):
        raise ValueError('wrong number of archived divisions')
    return queries, observations


def power_of_two(exponent):
    return Fraction(1 << exponent) if exponent >= 0 else Fraction(1, 1 << -exponent)


def round_positive_binary64(value):
    """Round a positive rational in the normal range without floating arithmetic."""
    if value <= 0:
        raise ValueError('the measured division profile requires positive operands')
    exponent = value.numerator.bit_length() - value.denominator.bit_length()
    if value < power_of_two(exponent):
        exponent -= 1
    scaled = value / power_of_two(exponent - 52)
    significand, remainder = divmod(scaled.numerator, scaled.denominator)
    if 2 * remainder > scaled.denominator or (2 * remainder == scaled.denominator and significand % 2):
        significand += 1
    if significand == 1 << 53:
        exponent += 1
        significand >>= 1
    if not (-1022 <= exponent <= 1023 and (1 << 52) <= significand < (1 << 53)):
        raise ValueError('the observation is outside the modeled finite normal range')
    encoding = ((exponent + 1023) << 52) | (significand - (1 << 52))
    return encoding, significand * power_of_two(exponent - 52)


def round_divisions(root, observations):
    current = {r['source']: r for r in read_csv(root / 'serialization-audit/bits.csv')}
    legacy = {r['source']: r for r in read_csv(root / 'serialization-audit/legacy-division/bits.csv')}
    directions = Counter()
    for row in observations:
        numerator, denominator = int(row['numerator']), int(row['denominator'])
        quotient = Fraction(numerator, denominator)
        rounded_quotient, _ = round_positive_binary64(quotient)
        _, rounded_reciprocal = round_positive_binary64(Fraction(1, denominator))
        product, _ = round_positive_binary64(numerator * rounded_reciprocal)
        for recorded in (current[row['site']], legacy[row['site']]):
            exact = f'{rounded_quotient:016x}'
            reconstructed = f'{product:016x}'
            if recorded['division_bits'] != exact or any(recorded[name] != reconstructed for name in (
                'reciprocal_product_bits', 'mathnet_bits', 'published_number_bits'
            )):
                raise ValueError('integer ratio reconstruction disagrees with a recorded binary64 result')
        if product == rounded_quotient:
            direction = 'equal'
        else:
            direction = 'below' if product < rounded_quotient else 'above'
            if abs(product - rounded_quotient) != 1:
                raise ValueError('a measured discrepancy is outside the adjacent binary64 values')
        directions[direction] += 1
    return {k: directions[k] for k in ('equal', 'below', 'above')}


def verify(root, data):
    manifest = read_json(root / 'serialization-audit/assemblies.json')
    queries, observations = work_for(root)
    ordinary = {(r['version'], r['site_id']): r for r in read_csv(root / 'scalar/vbSparkle.csv') if r['mode'] == 'visitor'}
    exactness = Counter()
    for row in observations:
        n, d = int(row['numerator']), int(row['denominator'])
        group = 'integer' if n % d == 0 else 'fractional'
        exactness[group, 'positions'] += 1
        exactness[group, 'different_from_host'] += row['host_numeric_equal'] == '0'
    result = {}
    for version, prefix in VERSIONS.items():
        loaded = read_json(data / f'{version}-loaded.json')
        expected = {k: manifest[prefix+k]['sha256'] for k in ('vbSparkle', 'MathNet.Symbolics')}
        if {x['name']: x['sha256'] for x in loaded} != expected:
            raise ValueError('the adapter loaded a different assembly')
        report = read_json(data / f'{version}-output.json')
        for request, actual in zip(queries, report['results'], strict=True):
            original = ordinary[version, request['key']]
            if any(request[k] != actual[k] for k in ('key','mode')) or actual['text_sent'] != request['text']:
                raise ValueError('adapter did not evaluate the archived request')
            if actual['exception_type'] is not None or not actual['reached_eof'] or actual['syntax_errors'] != 0:
                raise ValueError('unexpected parse or evaluation failure')
            if Decimal(actual['output']) != Decimal(original['tool_rhs']):
                raise ValueError('instrumented adapter changed the normal decimal result')
        result[version] = {'archived_outputs_repeated': len(queries), 'assemblies': loaded}
    numbers = {k: dict((part, n) for (g, part), n in exactness.items() if g==k) for k in sorted({g for g, _ in exactness})}
    return {'exact_quotient': numbers, 'integer_ratio_rounding': round_divisions(root, observations), 'by_version': result}


def verify_intervention(root, data):
    pin = read_json(root / 'serialization-audit/assemblies.json')
    queries, operands = work_for(root)
    distinct_operands = {(row['numerator'], row['denominator']) for row in operands}
    mismatched_positions = {row['site'] for row in operands if row['host_numeric_equal'] == '0'}
    outcomes = {}
    for version, prefix in VERSIONS.items():
        bit_path = (root / 'serialization-audit' / ('legacy-division' if prefix else '') / 'bits.csv')
        bits = {row['source']: row for row in read_csv(bit_path)}
        measurements = {}
        patched_digests = set()
        for trial in ('control', 'direct'):
            tag = data / f'{version}-{trial}'
            count = int(tag.with_name(tag.name + '-count.txt').read_text(encoding='ascii'))
            modules = {m['name']: m for m in read_json(tag.with_name(tag.name + '-modules.json'))}
            patched_sha = modules['MathNet.Symbolics']['sha256']
            original_sha = pin[prefix + 'MathNet.Symbolics']['sha256']
            audit = tag.with_name(tag.name + '-il.txt').read_text(encoding='utf-8')
            if (count != len(queries) or modules['vbSparkle']['sha256'] != pin[prefix + 'vbSparkle']['sha256']
                    or patched_sha == original_sha or patched_sha in patched_digests
                    or f'mode={trial} input_sha256={original_sha}' not in audit):
                raise ValueError('instrumented library or entry count did not match the control')
            patched_digests.add(patched_sha)
            report = read_json(tag.with_name(tag.name + '-results.json'))
            if report['runtime'] != pin['runtime'] or report['vbsparkle_dll_sha256'] != pin[prefix + 'vbSparkle']['sha256']:
                raise ValueError('counterfactual did not use the pinned runtime and tool')
            mismatches = set()
            for request, actual in zip(queries, report['results'], strict=True):
                key = request['key']
                if (actual['key'] != key or actual['mode'] != request['mode'] or actual['text_sent'] != request['text']
                        or actual['exception_type'] is not None or actual['syntax_errors'] != 0 or not actual['reached_eof']):
                    raise ValueError('counterfactual changed the necessary authenticated input')
                observed = struct.pack('>d', float(actual['output'])).hex()
                column = 'published_number_bits' if trial == 'control' else 'division_bits'
                if observed != bits[key][column]:
                    raise ValueError('counterfactual binary64 result differed from its prediction')
                if observed != bits[key]['division_bits']:
                    mismatches.add(key)
            if mismatches != (mismatched_positions if trial == 'control' else set()):
                raise ValueError('counterfactual affected the wrong source positions')
            measurements[trial] = {'operator_entries': count, 'host_mismatches': len(mismatches),
                                   'loaded_arithmetic_sha256': patched_sha}
        outcomes[version] = measurements
    return {'positions': len(queries), 'distinct_operand_pairs': len(distinct_operands),
            'distinct_mismatching_operand_pairs': len({
                (row['numerator'], row['denominator']) for row in operands if row['site'] in mismatched_positions
            }), 'by_version': outcomes}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--root', type=Path, required=True)
    p.add_argument('--work', type=Path)
    p.add_argument('--results', type=Path)
    p.add_argument('--intervention', type=Path)
    p.add_argument('--out', type=Path)
    args = p.parse_args()
    if args.work is not None:
        args.work.write_text(json.dumps(work_for(args.root)[0], indent=2) + '\n', encoding='utf-8')
    if args.results is not None:
        args.out.write_text(json.dumps(verify(args.root, args.results), indent=2) + '\n', encoding='utf-8')
    if args.intervention is not None:
        args.out.write_text(json.dumps(verify_intervention(args.root, args.intervention), indent=2) + '\n', encoding='utf-8')


if __name__ == '__main__':
    main()
