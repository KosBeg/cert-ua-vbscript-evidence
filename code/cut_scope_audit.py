"""Check whether two SARIF reporting flows share an observation-order scale."""

import argparse
import json
from itertools import combinations, product
from pathlib import Path
import sys


def load_tools(root):
    sys.path.insert(0, str(root / 'code'))
    from visit_audit import CUTS, capture, origin
    from check_observations import decimal_text, normalized
    return CUTS, capture, origin, decimal_text, normalized


def alignment_candidates(cuts, sparse_cuts, full, projections):
    def phase(cut):
        return cut.split(".")[1]

    def visit(cut):
        return cut.split(".")[0]

    actual = tuple(sparse_cuts)
    result = {}
    for name, partial in projections.items():
        candidates = []
        for proposed in combinations(cuts, len(sparse_cuts)):
            comparisons = zip(proposed, sparse_cuts, strict=True)
            if all(partial[r].items() <= full[l].items() for l, r in comparisons):
                candidates.append(proposed)
        by_phase = [a for a in candidates if all(phase(l) == phase(r) for l, r in zip(a, actual, strict=True))]
        same_visit = [a for a in by_phase if len({visit(c) for c in a}) == 1]
        if actual not in same_visit:
            raise ValueError("the known observation mapping was lost during order comparison")
        result[name] = {"monotone_and_value_compatible": len(candidates),
                        "also_same_phase": len(by_phase), "also_one_visit": len(same_visit)}
    return result


def derive(root):
    cuts, capture, origin, decimal_text, normalized = load_tools(root)
    source = origin(root)
    visits = root / 'cut-audit' / 'visits'
    fields = {'full': ('maxWait', 'waited'), 'overlap': ('maxWait',)}
    observed = {}
    for label, names in fields.items():
        path = visits / 'native-1' / f'visit-{label}.txt'
        if path.read_bytes() != (visits / 'native-2' / path.name).read_bytes():
            raise ValueError('native replay changed captured values or order')
        observed[label] = capture(path, names)
    full_host, version, full, full_sha = observed['full']
    part_host, part_version, part, part_sha = observed['overlap']
    if (part_host, part_version) != (full_host, version):
        raise ValueError('captures must share the calibrated host')
    if any(normalized(part[c]) != {'maxwait': normalized(full[c])['maxwait']} for c in cuts):
        raise ValueError('the independent captures disagree on their known overlap')

    def state(values):
        return {name: {'text': f'{subtype} {decimal_text(value)}'}
                for name, (subtype, value) in normalized(values).items()}

    initial = state(full['C0'])
    immutable = {'maxwait': initial.pop('maxwait')}
    if any(state(part[c]) != immutable for c in cuts):
        raise ValueError('maxWait is not immutable in the measured prefix')
    step = source['points']['step_waited']
    inits = source['points']
    def location(c):
        left, right = (inits['init_maxWait']['start'], inits['init_waited']['end']) if c == 'C0' else (step['start'], step['end'])
        return {'physicalLocation': {'artifactLocation': {'index': 0},
                                     'region': {'byteOffset': left, 'byteLength': right-left}}}

    dense_order = dict(zip(cuts, range(len(cuts)), strict=True))
    sparse_cuts = (cuts[0], *cuts[-2:])
    local_order = dict(zip(sparse_cuts, range(len(sparse_cuts)), strict=True))
    logs = {'full': full_sha, 'overlap': part_sha}
    profile = f'Native VBScript {version}; two isolated authentic updates'

    def native_result(title, order, binding_map, log):
        sequence = [{'location': location(c), 'state': state(binding_map[c]), 'executionOrder': rank}
                    for c, rank in order.items()]
        return {'ruleId': 'verified-observation', 'ruleIndex': 0, 'level': 'note', 'kind': 'informational',
                'message': {'text': title}, 'locations': [sequence[1]['location']],
                'codeFlows': [{'threadFlows': [{'id': title, 'initialState': initial,
                                                'immutableState': immutable, 'locations': sequence}]}],
                'properties': {'nativeCaptureSha256': log, 'profile': profile}}

    digest = source['sha256']
    def document(sparse_order):
        return {'version': '2.1.0',
                '$schema': 'https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/schemas/sarif-schema-2.1.0.json',
                'runs': [{'tool': {'driver': {'name': 'Typed observation audit',
                                              'version': (root/'SARIF_EXPORTER_VERSION').read_text().strip(),
                                              'informationUri': 'https://github.com/KosBeg/cert-ua-vbscript-evidence',
                                              'rules': [{'id': 'verified-observation', 'shortDescription': {'text': 'Verified local observation'}}]}},
                          'artifacts': [{'location': {'uri': 'urn:sha256:' + digest}, 'hashes': {'sha-256': digest}}],
                          'results': [native_result('Full native record', dense_order, full, full_sha),
                                      native_result('Projection of the second visit', sparse_order, part, part_sha)]}]}

    options = {'local': local_order, 'calibrated': {c: dense_order[c] for c in sparse_cuts}}
    documents = {form: document(scale) for form, scale in options.items()}
    diagnostics = {}
    for form, sarif in documents.items():
        full_result, part_result = sarif['runs'][0]['results']
        baseline, candidate = [x['codeFlows'][0]['threadFlows'][0] for x in (full_result, part_result)]
        if baseline['initialState'] != candidate['initialState'] or baseline['immutableState'] != candidate['immutableState']:
            raise ValueError('input bindings differ between paired traces')
        check = {'considered': 0, 'correct': [], 'false_matches': [], 'missed': []}
        for (left, f), (right, p) in product(zip(cuts[1:], baseline['locations'][1:], strict=True),
                                             zip(sparse_cuts[1:], candidate['locations'][1:], strict=True)):
            common = f['state'].keys() & p['state'].keys()
            predicted = f['location'] == p['location'] and f['executionOrder'] == p['executionOrder'] and all(f['state'][k] == p['state'][k] for k in common)
            if not common:
                raise ValueError('a comparison does not have an independently observed overlap')
            check['considered'] += 1
            row = {'full_cut': left, 'projected_cut': right, 'observed_states_differ': normalized(full[left]) != normalized(full[right])}
            if predicted:
                check['correct' if left == right else 'false_matches'].append(row)
            elif left == right:
                check['missed'].append(row)
        diagnostics[form] = check
    waited = visits / 'waited'
    first = waited / 'native-1/visit-waited.txt'
    if first.read_bytes() != (waited / 'native-2' / first.name).read_bytes():
        raise ValueError('second waited projection did not reproduce')
    host, engine, waited_values, waited_sha = capture(first, ('waited',))
    if (host, engine) != (full_host, version):
        raise ValueError('waited projection uses a different host')
    full_states = {c: normalized(full[c]) for c in cuts[1:]}
    projections = {name: {c: normalized(records[c]) for c in sparse_cuts[1:]}
                   for name, records in (('maxWait', part), ('waited', waited_values))}
    alignments = alignment_candidates(cuts[1:], sparse_cuts[1:], full_states, projections)
    return documents, {'source_sha256': digest, 'full_visit_ids': list(cuts[1:]),
                       'projected_visit_ids': list(sparse_cuts[1:]), 'captured_log_sha256': logs,
                       'comparisons': diagnostics,
                       'order_and_value_alignment': {'waited_capture_sha256': waited_sha, 'candidate_counts': alignments}}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--root', required=True, type=Path)
    p.add_argument('--out', required=True, type=Path)
    a = p.parse_args()
    a.out.mkdir(parents=True, exist_ok=True)
    documents, observations = derive(a.root)
    for name, data in {**{f'{k}-order.sarif': v for k, v in documents.items()}, 'summary.json': observations}.items():
        (a.out / name).write_text(json.dumps(data, indent=2) + '\n', encoding='utf-8')


if __name__ == '__main__':
    main()
