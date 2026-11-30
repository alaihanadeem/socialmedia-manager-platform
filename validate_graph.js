const sqlite3 = require('/usr/local/lib/node_modules/n8n/node_modules/sqlite3') || require('sqlite3');
const db = new sqlite3.Database('/home/node/.n8n/database.sqlite');

db.get('SELECT nodes, connections FROM workflow_entity WHERE id = "x0nTMEP0yzvnQsf9"', (err, row) => {
  if (err) { console.error(err); return; }
  const nodes = JSON.parse(row.nodes);
  const connections = JSON.parse(row.connections);
  
  const nodeNames = new Set(nodes.map(n => n.name));
  console.log('Nodes in workflow:', Array.from(nodeNames));
  
  // Check all connections targets and sources
  for (const [source, conn] of Object.entries(connections)) {
    if (!nodeNames.has(source)) {
      console.warn('Source node NOT found in nodes array:', source);
    }
    if (conn.main) {
      for (const outputGroup of conn.main) {
        for (const item of outputGroup) {
          if (!nodeNames.has(item.node)) {
            console.error('Target node NOT found in nodes array:', item.node);
          }
        }
      }
    }
  }

  // Check if any node is null or missing disabled
  nodes.forEach(n => {
    if (!n) console.error('Found null node!');
    else if (n.disabled === undefined) n.disabled = false;
  });

  db.close();
});
