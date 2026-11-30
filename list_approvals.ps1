$raw = [System.IO.File]::ReadAllText("C:\Users\Muhammad\.gemini\antigravity\scratch\socialmedia-manager\data\database.json")
$json = $raw | ConvertFrom-Json
foreach ($app in $json.approvals) {
    Write-Output "ID: $($app.id) | Media: $($app.media_type) | Title: $($app.title)"
}
