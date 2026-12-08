"""Validate the native .NET logs and compare actual separators across runtimes."""

import argparse
from collections import Counter
from decimal import Decimal
import json
from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
from tool_culture import CULTURES, read_json, summarize


VERSIONS = {'legacy': '1.0.0', 'current': '1.2.1.1'}


def read_capture(directory):
    status = (directory / 'status.txt').read_text(encoding='ascii').splitlines()
    host = (directory / 'host.txt').read_text(encoding='ascii')
    if (directory / 'dotnet-host.txt').is_file():
        host += (directory / 'dotnet-host.txt').read_text(encoding='ascii')
    if '10.0.20348.587' not in host or 'Microsoft.NETCore.App 8.0.34' not in host:
        raise ValueError('native host inventory does not match the recorded experiment')
    if status and status[-1].strip() == 'Done':
        status.pop()
    cases = {}
    for line in status:
        kind, culture, code = line.split()
        if kind not in VERSIONS or culture not in CULTURES or code != '0' or (kind, culture) in cases:
            raise ValueError('failed, duplicate, or unexpected native adapter invocation')
        result = read_json(directory / f'{kind}-{culture}.json')
        if result['runtime'] != '.NET 8.0.34' or result['os'] != 'Microsoft Windows 10.0.20348':
            raise ValueError('adapter output refers to a different .NET runtime or host')
        cases[kind, culture] = {'version': VERSIONS[kind], 'requested_culture': culture, **result}
    return cases


def capture_windows(directory):
    expected = [(kind, culture) for kind in VERSIONS for culture in CULTURES]
    measurements = {}
    repeats = Counter()
    per_boot = {}
    for path in sorted(directory.glob('run-*')):
        observed = read_capture(path)
        per_boot[path.name] = len(observed)
        for key, row in observed.items():
            if key in measurements and measurements[key] != row:
                raise ValueError('native boots returned different records for the same setting')
            repeats[key] += 1
            measurements[key] = row
    if measurements.keys() != set(expected):
        raise ValueError('the archived Windows measurements do not cover all requested settings')
    return {'cases': [measurements[key] for key in expected]}, per_boot, sum(n > 1 for n in repeats.values())


def value_of(case):
    case_token, = [r for r in case['results'] if r['key'] == 'literal']
    if case_token['exception_type'] is not None:
        return 'format-error'
    return format(Decimal(case_token['output'].strip()).normalize(), 'f')


def compare(root, directory):
    native, boot_counts, repeated = capture_windows(directory)
    linux = read_json(root / 'serialization-audit/tool-locale.json')
    grouped = {'windows_nls': summarize(root, native), 'linux_icu': summarize(root, linux)}
    keys = ('version', 'requested_culture')
    linux_results = {tuple(v[k] for k in keys): v for v in linux['cases']}
    differences = []
    for windows in native['cases']:
        key = tuple(windows[k] for k in keys)
        linux_case = linux_results[key]
        if windows['runtime'] != linux_case['runtime'] or windows['vbsparkle_dll_sha256'] != linux_case['vbsparkle_dll_sha256']:
            raise ValueError('platform comparison requires the same runtime version and vbSparkle assembly')
        w = (windows['decimal_separator'], windows['group_separator'])
        l = (linux_case['decimal_separator'], linux_case['group_separator'])
        if w != l:
            differences.append({'version': key[0], 'culture': key[1], 'windows_separators': w, 'linux_separators': l,
                                'windows_outcome': value_of(windows), 'linux_outcome': value_of(linux_case)})
    difference_counts = Counter(d['version'] for d in differences if d['windows_outcome'] != d['linux_outcome'])
    return {'observations_per_backend': len(native['cases']), 'calls_per_observation': 3,
            'windows_cases_per_boot': boot_counts, 'windows_cases_repeated': repeated,
            'outcomes': grouped, 'changed_separators': differences,
            'changed_outcome_count': sum(difference_counts.values()),
            'changed_outcomes_by_version': dict(difference_counts)}


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--root', type=Path, required=True)
    p.add_argument('--logs', type=Path, required=True)
    p.add_argument('--out', type=Path, required=True)
    args = p.parse_args()
    sys.stdout.reconfigure(encoding='utf-8')
    args.out.write_text(json.dumps(compare(args.root, args.logs), ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


if __name__ == '__main__':
    main()
