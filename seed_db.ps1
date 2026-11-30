# Load agents-config and initialize data/database.json
$agentsPath = "C:\Users\Muhammad\.gemini\antigravity\scratch\socialmedia-manager\js\agents-config.js"
$jsContent = [System.IO.File]::ReadAllText($agentsPath)

# Extract JSON array from "window.SMG_AGENTS = [ ... ];"
$startIndex = $jsContent.IndexOf("[")
$endIndex = $jsContent.LastIndexOf("]")
$jsonStr = $jsContent.Substring($startIndex, $endIndex - $startIndex + 1)
$agents = $jsonStr | ConvertFrom-Json

# Initial Jobs Table (Real realistic initial records so metrics and grid immediately render dynamically)
$now = [DateTime]::UtcNow
$initialJobs = @(
    [PSCustomObject]@{
        id = "job_rec_001"
        job_id = "job-1792164683109"
        workflow_key = "WF-01"
        tenant_id = "tenant-alpha-001"
        user_id = "usr_admin_001"
        user_email = "muhammad.admin@socialmedia.nl"
        user_name = "Muhammad Admin"
        user_role = "Super Administrator"
        mode = "mock"
        duration_ms = 184
        status = "succeeded"
        http_status = 200
        tokens_used = 1240
        usd_cost = 0.00248
        request_envelope = [PSCustomObject]@{
            job_id = "job-1792164683109"
            tenant_id = "tenant-alpha-001"
            workflow_key = "WF-01"
            event_type = "brand.intelligence.request"
            correlation_id = "corr-dyn-984"
            idempotency_key = "idem-dyn-984"
            locale = "nl-NL"
            deadline_at = $now.AddDays(2).ToString("o")
        }
        request_payload = [PSCustomObject]@{
            brand_name = "SocialMedia"
            market = "Benelux"
            prompt = "Analyze market positioning for AI SaaS workflow tools"
        }
        response_output = [PSCustomObject]@{
            action = "Extract brand positioning, target audience details, and tone of voice guidelines from tenant input"
            source = "tenant_id: tenant-alpha-001"
            context_language = "Netherlands Dutch"
        }
        response_headers = [PSCustomObject]@{
            "content-type" = "application/json; charset=utf-8"
            "status" = "200 OK"
            "etag" = 'W/"115-iSA6DXmBcbBzZrpWs4EKD/hTUic"'
        }
        handoff_event = "brand.profile.approved"
        timestamp = $now.AddHours(-3).ToString("HH:mm:ss")
        created_at = $now.AddHours(-3).ToString("o")
    },
    [PSCustomObject]@{
        id = "job_rec_002"
        job_id = "job-test-wf11-verify"
        workflow_key = "WF-11"
        tenant_id = "tenant-alpha-001"
        user_id = "usr_admin_001"
        user_email = "muhammad.admin@socialmedia.nl"
        user_name = "Muhammad Admin"
        user_role = "Super Administrator"
        mode = "mock"
        duration_ms = 210
        status = "succeeded"
        http_status = 200
        tokens_used = 890
        usd_cost = 0.00178
        request_envelope = [PSCustomObject]@{
            job_id = "job-test-wf11-verify"
            tenant_id = "tenant-alpha-001"
            workflow_key = "WF-11"
            event_type = "publish.due"
            correlation_id = "corr-11"
            idempotency_key = "idem-11"
            locale = "nl-NL"
            deadline_at = $now.AddDays(2).ToString("o")
        }
        request_payload = [PSCustomObject]@{
            platform = "LinkedIn"
            content = "Verifying WF-11 dispatch"
        }
        response_output = [PSCustomObject]@{
            dispatch = $true
        }
        response_headers = [PSCustomObject]@{
            "content-type" = "application/json; charset=utf-8"
            "status" = "200 OK"
        }
        handoff_event = "publishing.submitted"
        timestamp = $now.AddHours(-2).ToString("HH:mm:ss")
        created_at = $now.AddHours(-2).ToString("o")
    },
    [PSCustomObject]@{
        id = "job_rec_003"
        job_id = "job-test-wf05-verify"
        workflow_key = "WF-05"
        tenant_id = "tenant-alpha-001"
        user_id = "usr_admin_001"
        user_email = "muhammad.admin@socialmedia.nl"
        user_name = "Muhammad Admin"
        user_role = "Super Administrator"
        mode = "mock"
        duration_ms = 432
        status = "succeeded"
        http_status = 200
        tokens_used = 1580
        usd_cost = 0.00316
        request_envelope = [PSCustomObject]@{
            job_id = "job-test-wf05-verify"
            tenant_id = "tenant-alpha-001"
            workflow_key = "WF-05"
            event_type = "research.completed"
            correlation_id = "corr-05"
            idempotency_key = "idem-05"
            locale = "nl-NL"
        }
        request_payload = [PSCustomObject]@{
            brief = "Schrijf een LinkedIn post over B2B social media automatisering in Nederland"
        }
        response_output = [PSCustomObject]@{
            copy = [PSCustomObject]@{
                strategy = "Develop high-engagement, conversion-focused B2B LinkedIn copy tailored for Dutch founders."
            }
        }
        response_headers = [PSCustomObject]@{
            "content-type" = "application/json; charset=utf-8"
            "status" = "200 OK"
        }
        handoff_event = "copy.draft.ready"
        timestamp = $now.AddHours(-1).ToString("HH:mm:ss")
        created_at = $now.AddHours(-1).ToString("o")
    },
    [PSCustomObject]@{
        id = "job_rec_004"
        job_id = "job-test-wf18-verify"
        workflow_key = "WF-18"
        tenant_id = "tenant-alpha-001"
        user_id = "usr_admin_001"
        user_email = "muhammad.admin@socialmedia.nl"
        user_name = "Muhammad Admin"
        user_role = "Super Administrator"
        mode = "mock"
        duration_ms = 145
        status = "succeeded"
        http_status = 200
        tokens_used = 650
        usd_cost = 0.00130
        request_envelope = [PSCustomObject]@{
            job_id = "job-test-wf18-verify"
            tenant_id = "tenant-alpha-001"
            workflow_key = "WF-18"
            event_type = "spend.threshold"
            correlation_id = "corr-18"
            idempotency_key = "idem-18"
            locale = "nl-NL"
        }
        request_payload = [PSCustomObject]@{
            check = "budget_audit"
        }
        response_output = [PSCustomObject]@{
            message = "Operations and budget guardian audit executed cleanly."
            level = "info"
        }
        response_headers = [PSCustomObject]@{
            "content-type" = "application/json; charset=utf-8"
            "status" = "200 OK"
        }
        handoff_event = "ops.decision.logged"
        timestamp = $now.AddMinutes(-30).ToString("HH:mm:ss")
        created_at = $now.AddMinutes(-30).ToString("o")
    }
)

# Initial Approvals Table
$initialApprovals = @(
    [PSCustomObject]@{
        id = "candidate_smg_9821"
        tenant_id = "tenant-alpha-001"
        title = "De Toekomst van B2B Content Distributie in de Benelux"
        platform = "LinkedIn"
        generated_by = "WF-05 Text Copywriter"
        qa_score = 94
        content = "Waarom publiceren zoveel scale-ups content die niemand leest?`n`nOmdat traditionele bureaus uren verspillen aan handmatige copy in plaats van strategische positionering.`n`nHet SocialMedia multi-agent netwerk introduceert een nieuwe standaard:`n• WF-01 Brand Intelligence & tone-of-voice bewaking`n• WF-04 Rigoureuze fact-checking op Nederlandse benchmarks`n• WF-09 Geautomatiseerde compliance & brand safety`n`nResultaat: Direct 3.4x hogere interactieratio's op LinkedIn."
        hashtags = @("#B2BMarketing", "#SocialMedia", "#AgenticAI", "#SaaSNederland")
        status = "Pending Sign-off"
        created_at = $now.AddHours(-4).ToString("o")
    },
    [PSCustomObject]@{
        id = "candidate_smg_9822"
        tenant_id = "tenant-beta-002"
        title = "5 Strategische Lessen voor B2B Leadgeneratie in 2026"
        platform = "LinkedIn"
        generated_by = "WF-05 Text Copywriter"
        qa_score = 91
        content = "Leadgeneratie via social media verandert razendsnel.`n`nOntdek hoe VentureScale Rotterdam 42% meer gekwalificeerde demo-aanvragen genereert via geautomatiseerde n8n workflow dispatching."
        hashtags = @("#VentureScale", "#LeadGen", "#DutchB2B")
        status = "Pending Sign-off"
        created_at = $now.AddHours(-1).ToString("o")
    }
)

# Initial Calendar Posts Table
$initialCalendar = @(
    [PSCustomObject]@{
        id = "post_cal_01"
        tenant_id = "tenant-alpha-001"
        title = "Waarom 80% van B2B Social Media faalt in 2026"
        platform = "LinkedIn"
        scheduled_time = "Tomorrow at 08:30 CET"
        caption = "De meeste marketing teams verdrinken in ad-hoc content distributie. Met 19 gesynchroniseerde agent workflows automatiseert SMG je content van research tot approval."
        status = "Scheduled"
        aspect_ratio = "1:1"
        media_url = "https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?auto=format&fit=crop&w=600&q=80"
        agent_tags = @("WF-01", "WF-05", "WF-09")
        created_at = $now.AddDays(-1).ToString("o")
    },
    [PSCustomObject]@{
        id = "post_cal_02"
        tenant_id = "tenant-alpha-001"
        title = "5 Frameworks voor Enterprise AI Orchestration"
        platform = "Instagram"
        scheduled_time = "Thursday at 12:15 CET"
        caption = "Swipe door onze 5 visual slides over veilige n8n ingress gateways en human-in-the-loop review poorten. #B2BMarketing #DutchSaaS"
        status = "In QA Review"
        aspect_ratio = "4:5"
        media_url = "https://images.unsplash.com/photo-1634017839464-5c339ebe3cb4?auto=format&fit=crop&w=600&q=80"
        agent_tags = @("WF-03", "WF-06", "WF-07")
        created_at = $now.AddDays(-1).ToString("o")
    },
    [PSCustomObject]@{
        id = "post_cal_03"
        tenant_id = "tenant-beta-002"
        title = "Live Case Study: 340% Meer Organic Reach zonder Burnout"
        platform = "X (Twitter)"
        scheduled_time = "Friday at 17:00 CET"
        caption = "Hoe een B2B agency in Amsterdam hun wekelijkse social tijd halveerde met behulp van autonome agents en geautomatiseerde fact-checking."
        status = "Draft"
        aspect_ratio = "16:9"
        media_url = ""
        agent_tags = @("WF-04", "WF-05")
        created_at = $now.AddHours(-12).ToString("o")
    }
)

# Initial Tenants Table
$initialTenants = @(
    [PSCustomObject]@{
        id = "tenant-alpha-001"
        name = "SocialMedia HQ (Amsterdam)"
        role = "Owner"
        token = "test-ingress-token"
        locale = "nl-NL"
        monthly_budget_usd = 250
        created_at = $now.AddDays(-30).ToString("o")
    },
    [PSCustomObject]@{
        id = "tenant-beta-002"
        name = "VentureScale B2B (Rotterdam)"
        role = "Administrator"
        token = "test-ingress-token"
        locale = "nl-NL"
        monthly_budget_usd = 500
        created_at = $now.AddDays(-14).ToString("o")
    },
    [PSCustomObject]@{
        id = "tenant-gamma-003"
        name = "Nordic Growth Tech (Utrecht)"
        role = "Administrator"
        token = "test-ingress-token"
        locale = "nl-NL"
        monthly_budget_usd = 350
        created_at = $now.AddDays(-7).ToString("o")
    }
)

$db = [PSCustomObject]@{
    version = "1.0.0"
    initialized_at = $now.ToString("o")
    agents = $agents
    jobs = $initialJobs
    approvals = $initialApprovals
    calendar = $initialCalendar
    tenants = $initialTenants
}

$dbJson = $db | ConvertTo-Json -Depth 10
[System.IO.File]::WriteAllText("C:\Users\Muhammad\.gemini\antigravity\scratch\socialmedia-manager\data\database.json", $dbJson, [System.Text.Encoding]::UTF8)
Write-Host "Database successfully seeded at data/database.json" -ForegroundColor Green
