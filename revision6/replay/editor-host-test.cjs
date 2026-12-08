const fs = require('node:fs');
const path = require('node:path');
const vscode = require('vscode');
const input = require('./cases.json');
const microsoft = require('./microsoft.cjs');
const other = require('./other.cjs');

function count(bucket, label, kind) {
  bucket[label] ??= {};
  bucket[label][kind] = (bucket[label][kind] ?? 0) + 1;
}

exports.run = async function run() {
  const summary = {};
  const saved = path.join(__dirname,'../extension-host-results.json');
  const byFile = Map.groupBy(input.cases, row => row.document);
  let normalized = 0;
  let documents = 0;
  async function measure(doc, editor, lines, test, label, useTextFields, mode) {
    const { byteOffset, byteLength, ...textRegion } = test.region;
    const region = useTextFields ? textRegion : test.region;
    const key = test.report + '/' + test.container + '/' + label + '/' + mode;
    let actual;
    try {
      actual = mode === 'microsoft'
          ? microsoft.call([], doc, region)
          : other.call(region, doc).range;
    } catch (error) {
      const invalidRequestedLine = region.startLine > doc.lineCount &&
          error.message === 'Illegal value for `line`';
      if (!(error instanceof RangeError) && !invalidRequestedLine) throw error;
      count(summary, key, 'line-outside-text');
      return;
    }
    if (actual.start.line >= doc.lineCount || actual.end.line >= doc.lineCount) {
      count(summary,key,'range-outside-text');
    } else {
      const first = lines[actual.start.line];
      const last = lines[actual.end.line];
      const got = [
        first.offset + Math.min(actual.start.character,first.length),
        last.offset + Math.min(actual.end.character,last.length),
      ];
      count(summary,key, got.every((v,i) => v === test.expected[i]) ? 'exact' : 'other-bytes');
    }
    if (mode === 'microsoft' && useTextFields) {
      editor.selection = actual;
      editor.revealRange(actual, vscode.TextEditorRevealType.InCenterIfOutsideViewport);
    }
  }
  try {
    for (const [sha, cases] of byFile) {
      const raw = fs.readFileSync(path.join(__dirname,'cases-'+sha+'.bin'));
      const text = raw.toString('latin1');
      const doc = await vscode.workspace.openTextDocument({language:'plaintext',content:text});
      const lines = input.documents[sha];
      if (doc.getText() !== text) normalized += 1;
      if (doc.lineCount !== lines.length) throw Error('real editor has a different line inventory');
      for (let i=0;i<lines.length;i++) {
        const line=doc.lineAt(i);
        if (line.range.end.character !== lines[i].length ||
            line.firstNonWhitespaceCharacterIndex !== lines[i].leading) {
          throw Error('real editor disagrees with the line adapter at line '+i);
        }
      }
      documents += 1;
      const editor = await vscode.window.showTextDocument(doc, {preview:true});
      for (const test of cases) {
        for (const mode of ['microsoft','independent']) {
          await measure(doc, editor, lines, test, 'as-emitted', false, mode);
          if (test.region.startLine !== undefined || test.region.charOffset !== undefined) {
            await measure(doc, editor, lines, test, 'text-fields', true, mode);
          }
        }
      }
    }
    fs.writeFileSync(saved, JSON.stringify({ vscode: vscode.version,
      locale:vscode.env.language, documents, normalized_newline_documents:normalized,
      cases:input.cases.length, summary },null,2)+'\n');
  } catch (error) {
    fs.writeFileSync(saved, JSON.stringify({error:error.stack, documents, normalized, summary},null,2)+'\n');
    throw error;
  }
};
