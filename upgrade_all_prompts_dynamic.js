const sqlite3 = require('/usr/local/lib/node_modules/n8n/node_modules/sqlite3');
const db = new sqlite3.Database('/home/node/.n8n/database.sqlite');

const promptMap = {
  // WF-01 Brand Intelligence
  'qmAloeYDZThilyXJ': `=ROLE: Brand Intelligence Specialist for socialmedia.nl.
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
}`,

  // WF-02 Marketing Strategy
  'cUauNmVNEGRc4rXG': `=ROLE: Content Strategy & Planning Coordinator for socialmedia.nl.
TASK: Build a targeted multi-platform social media campaign strategy in Netherlands Dutch tailored strictly to the user request parameters.

USER REQUEST PARAMETERS:
{{ JSON.stringify($json.payload) }}

OUTPUT REQUIREMENT:
Generate a valid JSON object strictly matching these keys, with values written uniquely for the campaign parameters:
{
  "campaign_name": "{{ $json.payload.campaign_name || 'Social Growth Campaign' }}",
  "primary_objective": "{{ $json.payload.primary_objective || 'Brand Awareness & Engagement' }}",
  "channels": {{ JSON.stringify($json.payload.target_channels || ["LinkedIn", "Instagram"]) }},
  "core_message_dutch": "Kernboodschap in het Nederlands specifiek geformuleerd voor dit campagnedoel.",
  "content_themes": [
    "Contentthema 1 passend bij dit doel en doelgroep",
    "Contentthema 2 passend bij dit doel en doelgroep",
    "Contentthema 3 passend bij dit doel en doelgroep"
  ]
}`,

  // WF-04 Research & Fact Check
  'MfF3fDo6Imn8HS9y': `=ROLE: Senior Research & Fact-Checking Specialist for socialmedia.nl.
TASK: Verify claims, research factual context, evaluate credibility, and cite authoritative sources based strictly on the user request parameters.

USER REQUEST PARAMETERS:
{{ JSON.stringify($json.payload) }}

OUTPUT REQUIREMENT:
Generate a valid JSON object strictly matching these keys, auditing the specific topic and claims in USER REQUEST PARAMETERS:
{
  "topic": "{{ $json.payload.topic || 'Factual Claim Audit' }}",
  "audit_status": "VERIFIED_ACCURATE",
  "primary_findings": [
    {
      "claim": "Claim 1 uit de user request parameters",
      "verdict": "Oordeel over betrouwbaarheid en data-onderbouwing",
      "confidence_score": "92%",
      "source": "Gezaghebbende bron (bv. CBS Nederland, Eurostat of sectorbenchmark)"
    }
  ],
  "dutch_market_context": "Korte Nederlandse duiding van de betekenis van deze cijfers voor de doelgroep.",
  "approved_citations": [
    "Officiële bron 1",
    "Officiële bron 2"
  ]
}`,

  // WF-05 Text Copywriter
  'nY4TAjYlOIaOR0HB': `=ROLE: Senior Social Media Copywriter for socialmedia.nl.
TASK: Write engaging, platform-native social media copy based STRICTLY on the brief and target platform provided in USER REQUEST PARAMETERS.

USER REQUEST PARAMETERS:
{{ JSON.stringify($json.payload) }}

OUTPUT REQUIREMENT:
Generate a valid JSON object strictly matching these keys, with copy composed specifically for the brief in USER REQUEST PARAMETERS:
{
  "platform": "{{ $json.payload.platform || 'LinkedIn' }}",
  "hook_headline": "Schrijf een pakkende aandachttrekkende hook specifiek voor dit onderwerp en platform",
  "body_copy": "Schrijf overtuigende social media copy in natuurlijk Nederlands (nl-NL) gebaseerd op het content_brief",
  "call_to_action": "{{ $json.payload.call_to_action || 'Duidelijke activerende call to action' }}",
  "hashtags": [
    "#RelevanteHashtag1",
    "#RelevanteHashtag2",
    "#RelevanteHashtag3"
  ],
  "tone_of_voice": "Toon van de copy passend bij het merk"
}`,

  // WF-06 Creative Director
  'SRWUIcQVsxQlfdin': `=ROLE: Creative Director & Visual Design Lead for socialmedia.nl.
TASK: Generate a structured visual creative brief and layout specification based strictly on the user request parameters.

USER REQUEST PARAMETERS:
{{ JSON.stringify($json.payload) }}

OUTPUT REQUIREMENT:
Generate a valid JSON object strictly matching these keys, reflecting the visual format and mood in USER REQUEST PARAMETERS:
{
  "visual_format": "{{ $json.payload.visual_format || 'Multi-Slide Carousel (1080x1350)' }}",
  "art_direction_summary": "Visuele samenvatting in het Nederlands gebaseerd op de opgegeven art direction notes.",
  "color_palette": {
    "brand_palette_description": "{{ $json.payload.brand_palette || 'Brand Colors' }}"
  },
  "carousel_slides": [
    {
      "slide_number": 1,
      "headline": "Pakkende titel voor slide 1 passend bij het concept",
      "visual_concept": "Visuele omschrijving van slide 1",
      "layout_note": "Typografie en compositie instructies"
    },
    {
      "slide_number": 2,
      "headline": "Titel voor slide 2 (inhoud / verdieping)",
      "visual_concept": "Visuele omschrijving van slide 2",
      "layout_note": "Typografie en compositie instructies"
    },
    {
      "slide_number": 3,
      "headline": "Titel voor slide 3 (conclusie / call to action)",
      "visual_concept": "Visuele omschrijving van slide 3",
      "layout_note": "Typografie en compositie instructies"
    }
  ]
}`,

  // WF-07 Image Producer
  'Wo4guuh2wTpRCbjp': `=ROLE: Image Producer & Prompt Engineer for socialmedia.nl.
TASK: Generate structured AI image generation parameters, composition metadata, and Dutch WCAG alt-text based strictly on the user request prompt.

USER REQUEST PARAMETERS:
{{ JSON.stringify($json.payload) }}

OUTPUT REQUIREMENT:
Generate a valid JSON object strictly matching these keys, engineering the prompt directly from USER REQUEST PARAMETERS:
{
  "asset_id": "asset_img_smg_" + Date.now(),
  "optimized_diffusion_prompt": "Expand the scene in user prompt into an 8k photorealistic Midjourney / Stable Diffusion prompt with cinematic lighting and octane render tokens",
  "negative_prompt": "{{ $json.payload.negative_prompt || 'blurry, low resolution, distorted, amateur' }}",
  "aspect_ratio": "{{ $json.payload.aspect_ratio || '1:1 Square (1080x1080)' }}",
  "dimensions": { "width": 1080, "height": 1080 },
  "alt_text_nl": "Nederlandse toegankelijkheidsomschrijving (WCAG) die precies beschrijft wat er in de afbeelding te zien is.",
  "status": "ASSET_SPECIFICATION_READY"
}`,

  // WF-08 Video & Reels Producer
  'VaELRNkMAyzOSyKe': `=ROLE: Video & Reels Producer for socialmedia.nl.
TASK: Generate a complete 9:16 vertical video script, timeline storyboard, and Dutch voiceover narration based strictly on the user storyboard concept.

USER REQUEST PARAMETERS:
{{ JSON.stringify($json.payload) }}

OUTPUT REQUIREMENT:
Generate a valid JSON object strictly matching these keys, breaking down the user storyboard concept:
{
  "format": "9:16 Vertical Video (1080x1920)",
  "target_duration_sec": {{ $json.payload.video_duration_sec || 45 }},
  "voiceover_profile": "{{ $json.payload.voiceover_accent || 'Dutch Netherlands (Natural Corporate, Voice: Ruben)' }}",
  "hook_3s": "De gesproken openingszin van de eerste 3 seconden die direct de aandacht grijpt",
  "storyboard_scenes": [
    {
      "timestamp": "00:00 - 00:03",
      "visual": "Visuele omschrijving van de openingsscène",
      "spoken_script_nl": "Gesproken Nederlandse tekst van de hook",
      "on_screen_captions": "Korte tekst op scherm in hoofdletters"
    },
    {
      "timestamp": "00:03 - 00:20",
      "visual": "Visuele omschrijving van de kernscène",
      "spoken_script_nl": "Gesproken toelichting van de oplossing of het verhaal",
      "on_screen_captions": "Kernboodschap op scherm"
    },
    {
      "timestamp": "00:20 - 00:45",
      "visual": "Visuele omschrijving van de uitsmijter en CTA",
      "spoken_script_nl": "Gesproken oproep tot actie",
      "on_screen_captions": "CTA tekst op scherm"
    }
  ]
}`
};

db.serialize(() => {
  for (const [wfId, newPrompt] of Object.entries(promptMap)) {
    db.get("SELECT name, nodes, activeVersionId FROM workflow_entity WHERE id = ?", [wfId], (err, row) => {
      if (err || !row) return console.error('Error fetching', wfId, err);
      
      const nodes = JSON.parse(row.nodes);
      const agentNode = nodes.find(n => n.type.includes('agent'));
      if (!agentNode) return;
      
      agentNode.parameters = agentNode.parameters || {};
      agentNode.parameters.promptType = 'define';
      agentNode.parameters.text = newPrompt;
      
      const updatedNodesJson = JSON.stringify(nodes);
      
      db.run("UPDATE workflow_entity SET nodes = ?, updatedAt = datetime('now') WHERE id = ?", [updatedNodesJson, wfId], function(uErr) {
        if (uErr) return console.error('Failed entity update', wfId, uErr);
        console.log(`Updated dynamic prompt for ${row.name} (${wfId})`);
      });
      
      if (row.activeVersionId) {
        db.run("UPDATE workflow_history SET nodes = ? WHERE versionId = ?", [updatedNodesJson, row.activeVersionId]);
      }
    });
  }
});

setTimeout(() => {
  db.close(() => console.log('All dynamic prompts updated successfully.'));
}, 2500);
