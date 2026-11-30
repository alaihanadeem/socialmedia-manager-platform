const sqlite3 = require('/usr/local/lib/node_modules/n8n/node_modules/sqlite3') || require('sqlite3');
const db = new sqlite3.Database('/home/node/.n8n/database.sqlite');

db.run('UPDATE webhook_entity SET workflowId = "x0nTMEP0yzvnQsf9" WHERE webhookPath = "smg-scheduled-dispatcher-trigger"', (err) => {
  if (err) console.error(err);
  else console.log('Updated webhook_entity to point to x0nTMEP0yzvnQsf9');
  db.close();
});
