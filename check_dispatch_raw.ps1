$wf05Payload = @{
    workflow_key = "WF-05"
    event_type = "content.generate"
    task_payload = @{
        topic = "Artisan sourdough cold fermentation technique"
        channel = "Instagram & LinkedIn"
        call_to_action = "Save this technique and try our 48-hour levain process!"
    }
    tenant_id = "tenant_bakery_01"
} | ConvertTo-Json -Depth 6

$res = Invoke-WebRequest -Uri "http://localhost:3000/api/gateway/dispatch" -Method Post -Body $wf05Payload -ContentType "application/json" -UseBasicParsing
Write-Output "HTTP Status: $($res.StatusCode)"
Write-Output "Raw Content:"
Write-Output $res.Content
