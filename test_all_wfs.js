// End-to-End Automated Test Suite for SMG Multi-Agent Workflows (WF-01 to WF-19)
const http = require('http');

const INGRESS_WEBHOOK = 'http://localhost:5678/webhook/smg-gateway-ingress';

const testPayloads = [
  { key: 'WF-01', event: 'brand.intelligence.request', payload: { brand_name: 'Life Archive Studio', industry: 'Minimalist Architecture', target_audience: 'Modern creatives' } },
  { key: 'WF-02', event: 'brand.profile.approved', payload: { campaign_name: 'Winter Showcase 2026', primary_objective: 'Brand Reach', channels: ['Instagram', 'LinkedIn'] } },
  { key: 'WF-03', event: 'strategy.approved', payload: { time_horizon: 'Next 14 Days', posts_per_week: 5, content_pillars: ['Craftsmanship', 'Design Principles'] } },
  { key: 'WF-04', event: 'content.slot.created', payload: { topic: 'Sustainable concrete in modern architecture', primary_claims: ['Reduces carbon footprint by 35%'] } },
  { key: 'WF-05', event: 'research.completed', payload: { primary_language: 'en-US', platform: 'Instagram', hook_style: 'Contrarian', content_brief: 'Why less design is actually better design.' } },
  { key: 'WF-06', event: 'copy.draft.ready', payload: { visual_format: 'Multi-Slide Carousel', brand_palette: 'Slate and Stone', art_direction_notes: 'Editorial minimalist studio' } },
  { key: 'WF-07', event: 'creative.brief.approved', payload: { prompt: 'Minimalist concrete studio interior with soft natural sunlight', aspect_ratio: '1:1 Square' } },
  { key: 'WF-08', event: 'video.slot.ready', payload: { video_duration_sec: 30, hook_duration_sec: 3, voiceover_accent: 'Neutral Pro', storyboard_concept: 'Behind the scenes of crafting an archival table' } },
  { key: 'WF-09', event: 'content.package.ready', payload: { safety_threshold: '90%', check_claims: 'True', content_to_audit: 'Architecture that breathes. Designed to endure for generations.' } },
  { key: 'WF-10', event: 'qa.passed', payload: { reviewer_role: 'Creative Director', notification_channel: 'In-App', sla_deadline_hours: 24 } },
  { key: 'WF-11', event: 'publish.due', payload: { target_platforms: 'Instagram', publish_type: 'Immediate', simulate_dry_run: 'True' } },
  { key: 'WF-12', event: 'provider.webhook.received', payload: { post_id_reference: 'post_test_001', verify_external_permalink: 'True' } },
  { key: 'WF-13', event: 'daily.insights.schedule', payload: { metrics_timespan: 'Last 7 Days Rolling', include_story_metrics: 'True' } },
  { key: 'WF-14', event: 'weekly.insights.schedule', payload: { optimization_target: 'Comments & Dwell Time', minimum_sample_posts: 10 } },
  { key: 'WF-15', event: 'comment.received', payload: { incoming_comment_example: 'Where can I see the pricing for custom commissions?', response_tone: 'Helpful & Professional' } },
  { key: 'WF-16', event: 'connection.failed', payload: { lead_name: 'Elena Rostova', company_name: 'Atelier Nord', signal_source: 'Instagram DM' } },
  { key: 'WF-17', event: 'month.closed', payload: { report_month: 'October 2026', include_financial_roi: 'True' } },
  { key: 'WF-18', event: 'spend.threshold', payload: { monthly_spend_cap_usd: 250, kill_switch_state: 'Disarmed' } },
  { key: 'WF-19', event: 'deletion.requested', payload: { retention_policy_days: '90 Days', anonymize_lead_pii: 'True' } }
];

async function postJson(url, data) {
  return new Promise((resolve, reject) => {
    const u = new URL(url);
    const body = JSON.stringify(data);
    const req = http.request({
      hostname: u.hostname,
      port: u.port,
      path: u.pathname,
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer live-admin-token-9841',
        'x-ingress-token': 'live_dashboard_trigger',
        'X-Tenant-Id': 'tenant-life-archive-1793026146',
        'Content-Length': Buffer.byteLength(body)
      },
      timeout: 10000
    }, (res) => {
      let resData = '';
      res.on('data', chunk => resData += chunk);
      res.on('end', () => {
        try {
          resolve({ status: res.statusCode, data: JSON.parse(resData) });
        } catch (e) {
          resolve({ status: res.statusCode, raw: resData });
        }
      });
    });
    req.on('error', reject);
    req.on('timeout', () => { req.destroy(); reject(new Error('Timeout')); });
    req.write(body);
    req.end();
  });
}

async function runTests() {
  console.log('====================================================');
  console.log('SMG MULTI-AGENT INGRESS GATEWAY AUDIT (WF-01 TO WF-19)');
  console.log('====================================================\n');

  const results = [];
  for (const item of testPayloads) {
    const envelope = {
      job_id: `audit-${Date.now()}-${item.key}`,
      tenant_id: 'tenant-life-archive-1793026146',
      workflow_key: item.key,
      event_type: item.event,
      timestamp: Date.now()
    };
    const body = {
      envelope: envelope,
      mock_context: { tenant_id: 'tenant-life-archive-1793026146', authorized: true, kill_switch: false },
      payload: item.payload
    };

    const start = Date.now();
    try {
      const res = await postJson(INGRESS_WEBHOOK, body);
      const elapsed = Date.now() - start;
      const isSuccess = res.status >= 200 && res.status < 300;
      console.log(`[${isSuccess ? 'PASS' : 'WARN'}] ${item.key} (${item.event}) -> HTTP ${res.status} (${elapsed}ms)`);
      results.push({ key: item.key, status: res.status, elapsed, success: isSuccess, res: res.data || res.raw });
    } catch (err) {
      console.log(`[FAIL] ${item.key} -> Error: ${err.message}`);
      results.push({ key: item.key, error: err.message, success: false });
    }
  }

  console.log('\n====================================================');
  console.log(`Summary: Passed: ${results.filter(r => r.success).length} / ${results.length}`);
  console.log('====================================================');
}

runTests();
