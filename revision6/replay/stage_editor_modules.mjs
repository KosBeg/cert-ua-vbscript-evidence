import { createHash } from 'node:crypto';
import fs from 'node:fs';
import { stripTypeScriptTypes } from 'node:module';
import path from 'node:path';

const [first, second, out] = process.argv.slice(2);
const known = [
  [first, 'src/extension/regionToSelection.ts', 'microsoft', 'driftedRegionToSelection'],
  [second, 'src/region.ts', 'other', 'regionToRange'],
];
const recorded = JSON.parse(fs.readFileSync(new URL('../coordinates/viewer-results.json', import.meta.url), 'utf8'));
for (const [repository, file, name, exported] of known) {
  const raw = fs.readFileSync(path.join(repository, file), 'utf8');
  const digest = createHash('sha256').update(raw).digest('hex');
  if (!recorded.implementations.some(implementation =>
    implementation.path === file && implementation.source_sha256 === digest)) {
    throw Error('viewer source differs from the recorded version');
  }
  const source = raw.replace(/^import [^\r\n]*;\r?\n/gm, '').replace(/^export /gm, '');
  const imports = 'const vscode = require("vscode"); const {Range, Selection, Position} = vscode;\n' +
    'function measureDrift(){ throw Error("unexpected drift path"); }\n';
  fs.writeFileSync(path.join(out, name + '.cjs'),
    imports + stripTypeScriptTypes(source, { mode: 'strip' }) + '\nexports.call = ' + exported + ';\n');
}
