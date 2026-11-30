$json = Get-Content "C:\Users\Muhammad\.gemini\antigravity\scratch\all_workflows.json" -Raw | ConvertFrom-Json
foreach ($wf in $json) {
    if ($wf.name -like "*ingress*" -or $wf.name -like "*Router*") {
        Write-Host "Found WF: $($wf.name) (ID: $($wf.id))"
        foreach ($n in $wf.nodes) {
            Write-Host "   Node: $($n.name) ($($n.type))"
            if ($n.parameters.jsCode) {
                Write-Host "   --- JS Code Preview ---"
                Write-Host ($n.parameters.jsCode.Substring(0, [Math]::Min(300, $n.parameters.jsCode.Length)))
            }
        }
    }
}
