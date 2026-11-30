const { DatabaseSync } = require('node:sqlite');
const db = new DatabaseSync('/home/node/.n8n/database.sqlite');

const robustJsCode = [
  'const inputItem = $input.item.json;',
  'const rawText = inputItem.output || inputItem.text || (typeof inputItem === "string" ? inputItem : JSON.stringify(inputItem));',
  'const cleanedText = rawText.replace(/```json/gi, "").replace(/```/g, "").trim();',
  'let parsedData;',
  'try {',
  '  parsedData = JSON.parse(cleanedText);',
  '} catch (e) {',
  '  const firstBrace = cleanedText.indexOf("{");',
  '  const lastBrace = cleanedText.lastIndexOf("}");',
  '  if (firstBrace !== -1 && lastBrace !== -1) {',
  '    const jsonCandidate = cleanedText.substring(firstBrace, lastBrace + 1);',
  '    try {',
  '      parsedData = JSON.parse(jsonCandidate);',
  '    } catch (e2) {',
  '      try {',
  '        const sanitized = jsonCandidate.replace(/[\\u0000-\\u001F]+/g, (m) => (m === "\\n" ? "\\\\n" : (m === "\\t" ? "\\\\t" : " ")));',
  '        parsedData = JSON.parse(sanitized);',
  '      } catch (e3) {',
  '        parsedData = { raw_output: cleanedText, parse_fallback: true };',
  '      }',
  '    }',
  '  } else {',
  '    parsedData = { raw_output: cleanedText, parse_fallback: true };',
  '  }',
  '}',
  'return [{ json: parsedData }];'
].join('\n');

const rows = db.prepare('SELECT id, name, nodes FROM workflow_entity').all();
let updatedCount = 0;
for (const r of rows) {
  if (!r.nodes) continue;
  let nodes;
  try {
    nodes = JSON.parse(r.nodes);
  } catch(e) {
    continue;
  }
  let changed = false;
  for (const node of nodes) {
    if (node.name === 'Format & Guard Agent Output') {
      node.parameters = node.parameters || {};
      node.parameters.jsCode = robustJsCode;
      changed = true;
    }
  }
  if (changed) {
    db.prepare('UPDATE workflow_entity SET nodes = ? WHERE id = ?').run(JSON.stringify(nodes), r.id);
    updatedCount++;
    console.log('Patched robust parser into workflow:', r.name, '(' + r.id + ')');
  }
}
console.log('SUCCESS: Total workflows updated:', updatedCount);
