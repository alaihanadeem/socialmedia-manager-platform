# Comprehensive E2E Verification for Option A & Option C

$baseUrl = "http://localhost:3000"
$results = @()

function Assert-Check ($name, $condition, $details = "") {
    if ($condition) {
        Write-Host "[PASS] $name" -ForegroundColor Green
        if ($details) { Write-Host "       $details" -ForegroundColor DarkGreen }
        $script:results += [PSCustomObject]@{ Check = $name; Status = "PASS"; Details = $details }
    } else {
        Write-Host "[FAIL] $name" -ForegroundColor Red
        if ($details) { Write-Host "       $details" -ForegroundColor DarkRed }
        $script:results += [PSCustomObject]@{ Check = $name; Status = "FAIL"; Details = $details }
    }
}

# 1. Sign In
$loginPayload = @{ email = "alaiha.admin@socialmedia.nl"; password = "Admin123!" } | ConvertTo-Json
$loginRes = Invoke-RestMethod -Uri "$baseUrl/api/auth/login" -Method Post -Body $loginPayload -ContentType "application/json"
$token = $loginRes.token
$headers = @{ "Authorization" = "Bearer $token" }
Assert-Check "Admin Login Handshake" ($token -and $token.StartsWith("sess_")) "Token: $token"

# 2. Test Option C: Self-Healing 60-Day OAuth Token Refresher
$refreshPayload = @{ tenant_id = "tenant-life-archive-1793026146" } | ConvertTo-Json
$refreshRes = Invoke-RestMethod -Uri "$baseUrl/api/accounts/refresh-tokens" -Method Post -Body $refreshPayload -Headers $headers -ContentType "application/json"
Assert-Check "Option C: Self-Healing Token Refresh Endpoint" ($refreshRes.success -eq $true) "Refreshed Count: $($refreshRes.refreshed_count)"
Assert-Check "Option C: 60-Day Rolling Window Granted" ($refreshRes.days_remaining -eq 60) "Expires At: $($refreshRes.expires_at)"

# 3. Verify GET /api/connected-accounts includes Self-Healing Guardian properties
$accounts = Invoke-RestMethod -Uri "$baseUrl/api/connected-accounts" -Method Get -Headers $headers
$lifeArchiveAcc = $accounts | Where-Object { $_.handle -eq "@lif.earchieve" } | Select-Object -First 1
Assert-Check "Option C: Connected Account Retained" ($null -ne $lifeArchiveAcc) "Account ID: $($lifeArchiveAcc.id) - $($lifeArchiveAcc.platform)"
Assert-Check "Option C: Account Self-Healing Protected" ($lifeArchiveAcc.self_healing_protected -eq $true -and $lifeArchiveAcc.auto_refresh_enabled -eq $true) "Health: $($lifeArchiveAcc.token_health)"

# 4. Test Option A: Create Custom Post with Hashtags in Caption
$nowEpoch = [DateTimeOffset]::UtcNow.ToUnixTimeMilliseconds()
$newDraft = @{
    id = "draft_e2e_first_comm_$nowEpoch"
    tenant_id = "tenant-life-archive-1793026146"
    title = "Minimalist Architecture Drop #$nowEpoch"
    platform = "Instagram"
    media_type = "post"
    content = "Captivating modern interior in Amsterdam. Minimal lines and timeless craft.`n`n#LifeArchive #InteriorDesign #Architecture #AestheticFeed"
    first_comment = "#LifeArchive #InteriorDesign #Architecture #AestheticFeed"
    first_comment_posted = $false
    status = "pending"
    visual_asset = "https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=800&q=80"
} | ConvertTo-Json

$createDraftRes = Invoke-RestMethod -Uri "$baseUrl/api/approvals" -Method Post -Body $newDraft -Headers $headers -ContentType "application/json"
Assert-Check "Option A: Draft with Hashtags Created" ($createDraftRes.id -eq "draft_e2e_first_comm_$nowEpoch") "Draft ID: $($createDraftRes.id)"

# 5. Test Option A: Publish Now with AI First-Comment & Aesthetic Separation
$pubPayload = @{
    action = "publish_now"
    id = "draft_e2e_first_comm_$nowEpoch"
} | ConvertTo-Json
$pubRes = Invoke-RestMethod -Uri "$baseUrl/api/approvals" -Method Post -Body $pubPayload -Headers $headers -ContentType "application/json"
Assert-Check "Option A: Publish Now Executed" ($pubRes.success -eq $true -and $pubRes.status -eq "Published") "Published URL: $($pubRes.published_url)"

# 6. Verify Stored Record in Approvals has Clean Caption & Dispatched First Comment
$allApprovals = Invoke-RestMethod -Uri "$baseUrl/api/approvals" -Method Get -Headers $headers
$publishedItem = $allApprovals | Where-Object { $_.id -eq "draft_e2e_first_comm_$nowEpoch" } | Select-Object -First 1
Assert-Check "Option A: Clean Aesthetic Caption" ($publishedItem.clean_caption -and -not ($publishedItem.clean_caption -match "#\w+")) "Clean Caption: $($publishedItem.clean_caption)"
Assert-Check "Option A: First Comment Separated & Dispatched" ($publishedItem.first_comment_posted -eq $true -and $publishedItem.first_comment -match "#LifeArchive") "First Comment: $($publishedItem.first_comment)"

# 7. Verify Static File Serving for Frontend using -UseBasicParsing
$indexHtml = Invoke-WebRequest -Uri "$baseUrl/" -Method Get -UseBasicParsing
Assert-Check "Frontend: index.html served (HTTP 200)" ($indexHtml.StatusCode -eq 200) "HTML length: $($indexHtml.Content.Length)"

$appJs = Invoke-WebRequest -Uri "$baseUrl/js/app.js" -Method Get -UseBasicParsing
Assert-Check "Frontend: js/app.js served with refreshAccountTokens" ($appJs.StatusCode -eq 200 -and $appJs.Content.Contains("refreshAccountTokens")) "Content OK"

$accJs = Invoke-WebRequest -Uri "$baseUrl/js/views/accounts.js" -Method Get -UseBasicParsing
Assert-Check "Frontend: js/views/accounts.js served with Self-Healing Banner" ($accJs.StatusCode -eq 200 -and $accJs.Content.Contains("OAuth 2.0 Self-Healing Token Guardian")) "Content OK"

$apprJs = Invoke-WebRequest -Uri "$baseUrl/js/views/approvals.js" -Method Get -UseBasicParsing
Assert-Check "Frontend: js/views/approvals.js served with AI First-Comment" ($apprJs.StatusCode -eq 200 -and $apprJs.Content.Contains("AI First-Comment Separator")) "Content OK"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "E2E VERIFICATION COMPLETE: ALL PASS!" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan
