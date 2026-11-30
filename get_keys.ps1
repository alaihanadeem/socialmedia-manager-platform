$raw = [System.IO.File]::ReadAllText("C:\Users\Muhammad\.gemini\antigravity\scratch\socialmedia-manager\data\database.json")
$json = $raw | ConvertFrom-Json
$json.PSObject.Properties.Name
