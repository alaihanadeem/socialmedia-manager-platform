const sqlite3 = require('/usr/local/lib/node_modules/n8n/node_modules/sqlite3');
const db = new sqlite3.Database('/home/node/.n8n/database.sqlite');

const wfId = 'qmAloeYDZThilyXJ'; // WF-01

const newPrompt = `=ROLE: Brand Intelligence Specialist for socialmedia.nl.
TASK: Analyze the brand parameters in USER REQUEST PARAMETERS, extract brand positioning, target audience details, and tone of voice guidelines in Netherlands Dutch tailored strictly to this specific client.

USER REQUEST PARAMETERS:
{{ JSON.stringify($json.payload) }}

OUTPUT REQUIREMENT:
Generate a valid JSON object strictly matching these keys, with values written uniquely for the brand in USER REQUEST PARAMETERS:
{
  "brand_name": "{{ $json.payload.brand_name || 'Brand Name' }}",
  "industry": "{{ $json.payload.industry || 'Industry' }}",
  "positioning_statement": "Schrijf een krachtige positioneringszin in het Nederlands specifiek voor dit merk en deze branche.",
  "core_value_propositions": [
    "Onderscheidend verkoopargument 1 specifiek voor dit merk",
    "Onderscheidend verkoopargument 2 specifiek voor dit merk",
    "Onderscheidend verkoopargument 3 specifiek voor dit merk"
  ],
  "target_audience_profile": {
    "primary_persona": "Doelgroep persona gebaseerd op de opgegeven target audience",
    "pain_points": [
      "Knelpunt of behoefte 1 van deze doelgroep",
      "Knelpunt of behoefte 2 van deze doelgroep"
    ],
    "desired_outcomes": [
      "Gewenst resultaat 1 van deze doelgroep",
      "Gewenst resultaat 2 van deze doelgroep"
    ]
  },
  "tone_of_voice_guidelines": {
    "formality": "Omgangsvorm gebaseerd op de opgegeven tone_of_voice",
    "keywords": ["Kernwaarde1", "Kernwaarde2", "Kernwaarde3"]
  }
}`;

db.get("SELECT name, nodes, activeVersionId FROM workflow_entity WHERE id = ?", [wfId], (err, row) => {
  if (err || !row) return console.error('Error fetching WF-01:', err);
  const nodes = JSON.parse(row.nodes);
  const agent = nodes.find(n => n.type.includes('agent'));
  agent.parameters.text = newPrompt;
  const updatedNodesJson = JSON.stringify(nodes);

  db.serialize(() => {
    db.run("UPDATE workflow_entity SET nodes = ?, updatedAt = datetime('now') WHERE id = ?", [updatedNodesJson, wfId]);
    if (row.activeVersionId) {
      db.run("UPDATE workflow_history SET nodes = ? WHERE versionId = ?", [updatedNodesJson, row.activeVersionId]);
    }
  });

  setTimeout(() => {
    db.close(() => console.log('WF-01 dynamic prompt updated.'));
  }, 1000);
});
