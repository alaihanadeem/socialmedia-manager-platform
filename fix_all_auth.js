const sqlite3 = require('/usr/local/lib/node_modules/n8n/node_modules/sqlite3');
const db = new sqlite3.Database('/home/node/.n8n/database.sqlite');

db.all("SELECT id, name, nodes, activeVersionId FROM workflow_entity WHERE name LIKE 'WF-%'", (err, rows) => {
  if (err) return console.error(err);

  for (const r of rows) {
    const nodes = JSON.parse(r.nodes);
    const authNode = nodes.find(n => n.name === 'Authorize And Guard');
    if (!authNode || !authNode.parameters?.jsCode) continue;

    let code = authNode.parameters.jsCode;
    // Replace payload extraction with robust version
    if (!code.includes('inp.raw_body?.payload')) {
      code = code.replace(
        /const payload\s*=\s*inp\.payload\s*\|\|\s*inp\.request_payload\s*\|\|\s*\{\};/g,
        'const payload = inp.payload || inp.raw_body?.payload || inp.raw_body?.request_payload || inp.request_payload || {};'
      );
      authNode.parameters.jsCode = code;

      const updatedNodesJson = JSON.stringify(nodes);
      db.run("UPDATE workflow_entity SET nodes = ?, updatedAt = datetime('now') WHERE id = ?", [updatedNodesJson, r.id]);
      if (r.activeVersionId) {
        db.run("UPDATE workflow_history SET nodes = ? WHERE versionId = ?", [updatedNodesJson, r.activeVersionId]);
      }
      console.log(`Updated Authorize And Guard in ${r.name} (${r.id})`);
    }
  }

  setTimeout(() => {
    db.close(() => console.log('All Authorize And Guard updates complete.'));
  }, 1500);
});
