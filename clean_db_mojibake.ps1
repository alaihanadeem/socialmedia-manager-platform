$path = "C:\Users\Muhammad\.gemini\antigravity\scratch\socialmedia-manager\data\database.json"
$text = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

# Replace common mojibake sequences
$text = $text.Replace("âœ¨", "✨")
$text = $text.Replace("ðŸ‘‡", "👇")
$text = $text.Replace("âš¡", "⚡")
$text = $text.Replace("ðŸš€", "🚀")
$text = $text.Replace("âœ”", "✔")
$text = $text.Replace("ðŸ'¬", "💬")
$text = $text.Replace("ðŸ", "")
$text = $text.Replace("â", "")

[System.IO.File]::WriteAllText($path, $text, [System.Text.Encoding]::UTF8)
Write-Output "Cleaned database.json mojibake successfully!"
