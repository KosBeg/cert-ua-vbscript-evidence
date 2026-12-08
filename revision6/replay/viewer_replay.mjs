import { createHash } from 'node:crypto';
import fs from 'node:fs';
import { stripTypeScriptTypes } from 'node:module';
import vm from 'node:vm';

const MS = 'src/extension/regionToSelection.ts';
const SECOND = 'src/region.ts';

class Position {
  constructor(line, character) {
    this.line = line;
    this.character = character;
  }
  before(other) {
    return this.line < other.line || this.line === other.line && this.character < other.character;
  }
}

class Range {
  constructor(first, second, line, column) {
    let start = first;
    let end = second;
    if (typeof first === 'number') {
      start = new Position(first, second);
      end = new Position(line, column);
    }
    this.start = end.before(start) ? end : start;
    this.end = end.before(start) ? start : end;
    this.isEmpty = this.start.line === this.end.line && this.start.character === this.end.character;
  }
}

class Selection extends Range {
  constructor(...args) {
    super(...args);
  }
}

// The unmodified viewer range function receives a TextDocument-compatible
// adapter with byte-verified line lengths (ASCII or explicitly declared Latin-1).
class Document {
  constructor(lines) {
    this.lines = lines;
    this.lineCount = lines.length;
  }
  lineAt(index) {
    const line = this.lines[index];
    if (!line) throw new RangeError('line outside document');
    return {
      firstNonWhitespaceCharacterIndex: line.leading,
      range: new Range(index, 0, index, line.length),
    };
  }
  positionAt(offset) {
    const index = this.lines.findLastIndex(line => line.offset <= offset);
    const n = Math.max(0, index);
    return new Position(n, Math.max(0, Math.min(this.lines[n].length, offset - this.lines[n].offset)));
  }
  validateRange(range) {
    return new Range(this.clamp(range.start), this.clamp(range.end));
  }
  clamp(pos) {
    if (pos.line >= this.lines.length) {
      return new Position(this.lines.length - 1, this.lines.at(-1).length);
    }
    return new Position(pos.line, Math.min(pos.character, this.lines[pos.line].length));
  }
  offsetAt(pos) {
    const valid = this.clamp(pos);
    return this.lines[valid.line].offset + valid.character;
  }
}

function load(root, rel, exported) {
  const raw = fs.readFileSync(root + '/' + rel, 'utf8');
  // Remove imports and export keywords for the injected module boundary only.
  // The function body is otherwise the upstream TypeScript, with types stripped.
  const body = raw.replace(/^import [^\r\n]*;\r?\n/gm, '').replace(/^export /gm, '');
  const code = stripTypeScriptTypes(body, { mode: 'strip' });
  const context = { Position, Range, Selection, vscode: { Position, Range, Selection },
                    measureDrift: () => { throw Error('unexpected drift path'); } };
  const method = vm.runInNewContext(code + '\n' + exported, Object.freeze(context), { timeout: 2000 });
  return { method, path: rel, source_sha256: createHash('sha256').update(raw).digest('hex') };
}

const [first, second, data] = process.argv.slice(2);
const microsoft = load(first, MS, 'driftedRegionToSelection');
const secondary = load(second, SECOND, 'regionToRange');
const input = JSON.parse(fs.readFileSync(data, 'utf8'));
const summary = {};

const tables = Object.fromEntries(Object.entries(input.documents).map(([key, lengths]) => [key, new Document(lengths)]));

function categories(report, result) {
  if (!summary[report]) summary[report] = {};
  summary[report][result] = (summary[report][result] ?? 0) + 1;
}

function observe(viewer, series, expected, doc, region) {
  const label = series + '/' + viewer;
  try {
    const span = viewer === 'microsoft' ? microsoft.method([], doc, region) : secondary.method(region, doc).range;
    if (span.start.line >= doc.lineCount || span.end.line >= doc.lineCount) {
      categories(label, 'range-outside-text');
      return;
    }
    const bounds = [doc.offsetAt(span.start), doc.offsetAt(span.end)];
    categories(label, bounds[0] === expected[0] && bounds[1] === expected[1] ? 'exact' : 'other-bytes');
  } catch (error) {
    if (error.name !== 'RangeError') throw error;
    categories(label, 'line-outside-text');
  }
}

for (const test of input.cases) {
  const { report, container, document, region, expected } = test;
  const doc = tables[document];
  for (const viewer of ['microsoft', 'independent']) {
    observe(viewer, report + '/' + container + '/as-emitted', expected, doc, region);
    if (region.startLine !== undefined || region.charOffset !== undefined) {
      const { byteOffset, byteLength, ...textOnly } = region;
      observe(viewer, report + '/' + container + '/text-fields', expected, doc, textOnly);
    }
  }
}
console.log(JSON.stringify({ node: process.version, cases: input.cases.length, excluded: input.excluded,
                             implementations: [microsoft, secondary].map(({method, ...meta}) => meta),
                             summary }, null, 2));
