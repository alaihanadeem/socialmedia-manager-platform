param(
    [ValidateSet("Export", "Import", "Status")]
    [string]$Action = "Status"
)

$backupFile = "C:\Users\Muhammad\.gemini\antigravity\scratch\socialmedia-manager\n8n-wfs.backup.json"
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "  n8n Workflow Synchronizer & Health Manager" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

if ($Action -eq "Export") {
    Write-Host ">> Exporting all live workflows from n8n Docker container..." -ForegroundColor Yellow
    docker exec n8n n8n export:workflow --all --output=/tmp/live_export.json
    docker cp n8n:/tmp/live_export.json "$backupFile"
    Write-Host ">> Successfully exported all live workflows to n8n-wfs.backup.json" -ForegroundColor Green
}
elseif ($Action -eq "Import") {
    Write-Host ">> Importing workflows from n8n-wfs.backup.json into n8n Docker container..." -ForegroundColor Yellow
    docker cp "$backupFile" n8n:/tmp/all_wfs.json
    docker exec n8n n8n import:workflow --input=/tmp/all_wfs.json
    docker restart n8n
    Write-Host ">> Successfully imported all workflows and restarted container." -ForegroundColor Green
}
else {
    $health = try { Invoke-RestMethod -Uri "http://localhost:5678/healthz" -TimeoutSec 3 } catch { $null }
    $db = try { Get-Content "C:\Users\Muhammad\.gemini\antigravity\scratch\socialmedia-manager\data\database.json" -Raw | ConvertFrom-Json } catch { $null }
    $backendAlive = $false
    try {
        $testResp = Invoke-WebRequest -Uri "http://127.0.0.1:3000/" -UseBasicParsing -TimeoutSec 3 -ErrorAction Stop
        if ($testResp.StatusCode -eq 200) { $backendAlive = $true }
    } catch {
        $backendAlive = $false
    }
    
    Write-Host "n8n Container Health : $(if ($health) { 'ONLINE (port 5678)' } else { 'OFFLINE' })" -ForegroundColor $(if ($health) { 'Green' } else { 'Red' })
    Write-Host "Backend API Health   : $(if ($backendAlive) { 'ONLINE (port 3000)' } else { 'OFFLINE' })" -ForegroundColor $(if ($backendAlive) { 'Green' } else { 'Red' })
    Write-Host "Active Tenants       : $($db.tenants.Count)" -ForegroundColor Gray
    Write-Host "Calendar Posts       : $($db.calendar.Count)" -ForegroundColor Gray
    Write-Host "Pending Approvals    : $(($db.approvals | Where-Object { $_.status -eq 'Pending Review' }).Count)" -ForegroundColor Gray
    Write-Host "`nUsage:"
    Write-Host "  .\sync_workflows.ps1 -Action Export   # Backs up live container workflows to JSON"
    Write-Host "  .\sync_workflows.ps1 -Action Import   # Loads backup JSON workflows into live container"
    Write-Host "  .\sync_workflows.ps1 -Action Status   # Checks connection health across components"
}
