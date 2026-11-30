$wf11Payload = @{
    workflow_key = "WF-11"
    event_type = "content.publish"
    task_payload = @{
        title = "Sourdough Crumb Reveal"
        caption = "Look at the open crumb structure from 48-hour cold fermentation! #BakeryArt"
    }
    tenant_id = "tenant_bakery_01"
} | ConvertTo-Json -Depth 6

$wf11Res = Invoke-RestMethod -Uri "http://localhost:3000/api/gateway/dispatch" -Method Post -Body $wf11Payload -ContentType "application/json"
$wf11Res | ConvertTo-Json -Depth 5
