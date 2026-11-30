# SocialMedia Manager (SMG) 🚀
### Enterprise AI Multi-Agent Social Media Automation & Orchestration Platform

SocialMedia Manager (SMG) is a modern, production-grade enterprise web application designed to orchestrate 19 autonomous AI workflows for multi-channel social media marketing, content creation, quality assurance, and compliance governance.

---

## 🌟 Key Features

1. **Authentication, Role Profiles & Session Management**
   - Enterprise login / registration flow with email/password and mock OAuth Single Sign-On (Google Workspace, GitHub Enterprise, Microsoft Entra ID).
   - Pre-configured 1-click test personas:
     - **Muhammad Admin** (`Super Administrator` — full 19 agent access & multi-tenant authority).
     - **Sophie de Jong** (`Head of Growth Marketing` — campaign & content studio focus).
     - **Lars van Dijk** (`Legal & Brand Safety Officer` — approvals & compliance focus).
   - Global session persistence in browser storage (`localStorage`) with user profile, role, session token, and security telemetry.
   - Interactive User Profile menu with identity telemetry and one-click Sign Out.

2. **Dynamic Tenant & Credential Management**
   - Multi-tenant architecture allowing users to dynamically switch between organizations directly from the top header dropdown:
     - `tenant-alpha-001`: SocialMedia HQ (Amsterdam)
     - `tenant-beta-002`: VentureScale B2B (Rotterdam)
     - `tenant-gamma-003`: Nordic Growth Tech (Utrecht)
   - In-app "+ Register New Organization" modal to dynamically provision and configure custom tenant organizations on the fly.
   - Per-tenant dynamic Ingress Bearer Tokens and webhook endpoints.
   - Dedicated "Settings & API Keys" view for managing organization credentials, testing ingress ping, and auditing webhook execution history.

3. **Dynamic Ingress Payload Generation**
   - Automatically stamps the active user's session data (`user_id`, `user_name`, `user_email`, `user_role`, `session_id`), dynamic `tenant_id`, unique generated `job_id`, `correlation_id`, `idempotency_key`, and target locale into the outgoing envelope.
   - Synchronizes `mock_context` with active tenant authorization credentials so requests pass backend "Authorize And Guard" checks seamlessly.
   - Sends dynamic headers:
     - `Authorization: Bearer <tenant_token>`
     - `X-Tenant-Id: <active_tenant_id>`
     - `X-User-Id: <user_id>`

4. **Multi-Agent Control Center (WF-01 to WF-19)**
   - Direct execution interface for all 19 specialized AI workflows.
   - Dynamic interactive form builder tailored to each agent's specific input parameters.
   - Dual Dutch (`nl-NL`) and English localization presets.
   - Interactive Envelope Inspector & Mock Context Guard configurator (`job_id`, `tenant_id`, `workflow_key`, `locale`, `correlation_id`, `idempotency_key`, `deadline_at`, `authorized`, `kill_switch`).
   - Live execution loader with animated step indicators and execution timers.
   - Formatted JSON response viewer with one-click copy, syntax highlighting, and handoff event stream.

5. **Content Studio & Publishing Calendar**
   - Cross-platform scheduling calendar for LinkedIn, Instagram, X (Twitter), and TikTok.
   - Interactive content slot creator integrated with WF-03 (Calendar Planner) and WF-05 (Text Copywriter).
   - Filter by social network, publish state (Draft, In QA Review, Scheduled, Dispatched).
   - One-click immediate dispatch via WF-11 (Publish Dispatcher).

6. **Human-in-the-Loop Approvals & QA Review Queue**
   - Quality control checkpoint powered by WF-09 (Automated QA) and WF-10 (Approval Coordinator).
   - Brand safety and legal compliance scoring gauge (0-100%).
   - Four-point compliance checklist: Tone match, fact verification, GDPR compliance, and style guide adherence.
   - One-click actions: **Sign Off & Dispatch (WF-11)**, **Request Revision (WF-05/06)**, or **Reject**.

7. **Performance Analytics & Executive Reporting**
   - Cross-platform reach, impressions, and engagement rate metrics (WF-13 Analytics Collector).
   - Algorithmic optimization recommendations (WF-14 Optimization Strategist).
   - Automated executive monthly PDF/JSON report generation (WF-17 Monthly Reporting).

---

## 🏗️ Architecture & Backend Ingress Protocol

The frontend communicates directly with the n8n webhook gateway ingress endpoint:
```http
POST http://localhost:5678/webhook/smg-gateway-ingress
Authorization: Bearer test-ingress-token
X-Tenant-Id: tenant-alpha-001
X-User-Id: usr_admin_001
Content-Type: application/json
```

### Standard Payload Envelope Schema:
```json
{
  "mode": "mock",
  "envelope": {
    "job_id": "job-1729094000000",
    "tenant_id": "tenant-alpha-001",
    "workflow_key": "WF-01",
    "event_type": "brand.intelligence.request",
    "correlation_id": "corr-uuid-sample",
    "idempotency_key": "idem-hash-sample",
    "locale": "nl-NL",
    "deadline_at": "2026-10-18T14:00:00.000Z",
    "attempt": 1,
    "authenticated_session": {
      "user_id": "usr_admin_001",
      "user_name": "Muhammad Admin",
      "user_email": "muhammad.admin@socialmedia.nl",
      "user_role": "Super Administrator",
      "session_id": "sess_live_9841_smg"
    }
  },
  "mock_context": {
    "tenant_id": "tenant-alpha-001",
    "authorized": true,
    "kill_switch": false,
    "content_approved": true,
    "user_id": "usr_admin_001",
    "user_email": "muhammad.admin@socialmedia.nl",
    "session_id": "sess_live_9841_smg"
  },
  "payload": {
    "brand_name": "SocialMedia",
    "industry": "B2B SaaS & Growth Marketing",
    "market": "Benelux (NL/BE)",
    "competitors": ["SproutSocial", "Hootsuite"],
    "tone_of_voice": "Direct, Data-driven, Visionary (Dutch B2B)",
    "target_audience": "B2B founders & marketing teams in Netherlands/Flanders"
  }
}
```

---

## 🤖 19 Integrated Agent Workflows

| Key | Agent Name | Category | Primary Event Type | Autonomous Handoff |
| :--- | :--- | :--- | :--- | :--- |
| **WF-01** | Brand Intelligence | Strategy & Intelligence | `brand.intelligence.request` | WF-02 Marketing Strategy |
| **WF-02** | Marketing Strategy | Strategy & Intelligence | `brand.profile.approved` | WF-03 Calendar Planner |
| **WF-03** | Content Calendar Planner | Strategy & Intelligence | `strategy.approved` | WF-04 Research & Fact Check |
| **WF-04** | Research & Fact Check | Content Creation | `content.slot.created` | WF-05 Text Copywriter |
| **WF-05** | Text Copywriter | Content Creation | `research.completed` | WF-06 Creative Director |
| **WF-06** | Creative Director | Content Creation | `copy.draft.ready` | WF-07 Image / WF-08 Video |
| **WF-07** | Image Producer | Content Creation | `creative.brief.approved` | WF-09 Quality Assurance |
| **WF-08** | Video & Reels Producer | Content Creation | `video.slot.ready` | WF-09 Quality Assurance |
| **WF-09** | Quality Assurance | QA & Dispatch | `content.package.ready` | WF-10 Approval Coordinator |
| **WF-10** | Approval Coordinator | QA & Dispatch | `qa.passed` | WF-11 Publish Dispatcher |
| **WF-11** | Publish Dispatcher | QA & Dispatch | `publish.due` | WF-12 Delivery Reconciler |
| **WF-12** | Delivery Reconciler | QA & Dispatch | `provider.webhook.received` | WF-13 Analytics Collector |
| **WF-13** | Analytics Collector | Growth & Engagement | `daily.insights.schedule` | WF-14 Optimization Strategist |
| **WF-14** | Optimization Strategist | Growth & Engagement | `weekly.insights.schedule` | WF-02 Strategy / WF-03 Calendar |
| **WF-15** | Engagement Assistant | Growth & Engagement | `comment.received` | WF-16 Customer Success |
| **WF-16** | Customer Success | Growth & Engagement | `connection.failed` | External CRM / HubSpot |
| **WF-17** | Monthly Reporting | Governance & Ops | `month.closed` | Client Executive Portal |
| **WF-18** | Operations & Budget Guardian | Governance & Ops | `spend.threshold` | Security Escalation / Gateway |
| **WF-19** | Privacy & Retention | Governance & Ops | `deletion.requested` | GDPR Audit Archive |

---

## 🚀 How to Run the Application

### 1-Click Startup (Recommended)
Double-click `start.bat` or run in PowerShell:
```powershell
.\start.ps1
```
This automatically:
1. Validates the local Ollama LLM Engine (`qwen2.5:1.5b` on port 11434).
2. Verifies / starts the n8n Multi-Agent Workflow Engine Docker container on port 5678.
3. Launches the `server.ps1` dynamic backend daemon on port 3000.
4. Opens the Admin Cockpit directly in your default browser at **`http://localhost:3000/`**.

---

## 🔗 Real Social Media API Integrations

The platform features direct HTTPS API integrations with:
* **LinkedIn (OAuth 2.0 / `ugcPosts`):** Publishes verified posts directly to LinkedIn company pages or personal feeds.
* **Meta Graph API (Instagram & Facebook):** Publishes carousels, single images, and reels.
* **X (Twitter) v2 Developer API:** Publishes tweets and threads with write permissions.
* **Interactive Token Handshake:** Under **Connected Accounts**, click **"⚡ Test Token Handshake"** to test any developer token against live social network servers with real-time response latency and profile verification.
* **Sandbox Simulation Fallback:** Test tokens run safely in **Sandbox Mode** with zero external API costs.

---

## 📊 Admin Telemetry & Real-Time Analytics

* **Agent Fleet Execution Velocity:** Real-time horizontal bar meters tracking execution volume and average latency per AI agent.
* **Multi-Channel Distribution:** Live visual breakdown of posts scheduled and published across LinkedIn, Instagram, TikTok, Facebook, and X.
* **WF-18 Spend Guardian:** Real-time token consumption tracking and budget headroom visualization against the monthly \$250 limit.
