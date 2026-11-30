const sqlite3 = require('/usr/local/lib/node_modules/n8n/node_modules/sqlite3');
const db = new sqlite3.Database('/home/node/.n8n/database.sqlite');

const gwId = 'qRRHQ0b8l5CshXmq';

db.get("SELECT name, nodes, activeVersionId FROM workflow_entity WHERE id = ?", [gwId], (err, row) => {
  if (err || !row) return console.error('Error fetching gateway:', err);

  const nodes = JSON.parse(row.nodes);
  const vNode = nodes.find(n => n.name === 'Validate And Route');
  
  console.log('Original Validate And Route jsCode length:', vNode.parameters.jsCode.length);
  
  // Update Validate And Route to pass payload and context cleanly
  vNode.parameters.jsCode = `const req = $input.first().json;
const headers = req.headers || {};
const body = req.body || {};

const authHeader = headers['authorization'] || headers['x-ingress-token'] || '';
const env = body.envelope || {};
const reasons = [];

// Token & Envelope Validation
if (!authHeader) reasons.push('missing_ingress_token');
if (!env.job_id && !body.job_id) reasons.push('missing_job_id');
if (!env.tenant_id && !body.tenant_id) reasons.push('missing_tenant_id');
if (!env.workflow_key && !body.workflow_key) reasons.push('missing_workflow_key');

// Resolved values
const tenant_id = env.tenant_id || body.tenant_id || 'unknown';
const workflow_key = env.workflow_key || body.workflow_key || 'UNKNOWN';
const correlation_id = env.correlation_id || env.job_id || body.job_id || ('corr_' + Date.now());

// Map workflow key to live workflow ID in n8n
const workflowMap = {
  'WF-01': 'qmAloeYDZThilyXJ',
  'WF-02': 'cUauNmVNEGRc4rXG',
  'WF-03': 'dWeilcBRD6DOOzHe',
  'WF-04': 'MfF3fDo6Imn8HS9y',
  'WF-05': 'nY4TAjYlOIaOR0HB',
  'WF-06': 'SRWUIcQVsxQlfdin',
  'WF-07': 'Wo4guuh2wTpRCbjp',
  'WF-08': 'VaELRNkMAyzOSyKe',
  'WF-09': 'e6E3OiNpvFXaY3yG',
  'WF-10': 'w2UTsXbPIFEnQtKx',
  'WF-11': 'x0nTMEP0yzvnQsf9',
  'WF-12': 'wFVcjkWwh92NpyGV',
  'WF-13': '8g2OuLo6PXJ4N9TP',
  'WF-14': '0SqG115QcfwpoPIV',
  'WF-15': 'u4BzmTU71xNQuDjR',
  'WF-16': 'vFZVimpyta0sGLHd',
  'WF-17': 'ckanckPLxzgMo0qa',
  'WF-18': 'ZCD2Dq20gPApPP8s',
  'WF-19': 'wWsvp6qXH02cAszb'
};

const target_workflow_id = workflowMap[workflow_key] || '';
if (!target_workflow_id && workflow_key !== 'PING') {
  reasons.push('unsupported_workflow_key_' + workflow_key);
}

const ok = reasons.length === 0;

// CRITICAL: Extract user payload directly
const payload = body.payload || body.request_payload || {};
const context = body.context || body.mock_context || env.mock_context || {};

return [{
  json: {
    ok,
    reasons,
    tenant_id,
    workflow_key,
    correlation_id,
    target_workflow_id,
    envelope: env,
    payload: payload,
    context: context,
    raw_body: body,
    mode: body.mode || 'live',
    mock_context: body.mock_context || null
  }
}];`;

  const updatedNodesJson = JSON.stringify(nodes);

  db.serialize(() => {
    db.run("UPDATE workflow_entity SET nodes = ?, updatedAt = datetime('now') WHERE id = ?", [updatedNodesJson, gwId], (uErr) => {
      if (uErr) console.error('Error updating gateway entity:', uErr);
      else console.log('Successfully updated workflow_entity for Gateway');
    });

    if (row.activeVersionId) {
      db.run("UPDATE workflow_history SET nodes = ? WHERE versionId = ?", [updatedNodesJson, row.activeVersionId], (hErr) => {
        if (hErr) console.error('Error updating gateway history:', hErr);
        else console.log('Successfully updated workflow_history for Gateway');
      });
    }
  });

  setTimeout(() => {
    db.close(() => console.log('Gateway update completed.'));
  }, 1000);
});
