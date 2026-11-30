$path = "C:\Users\Muhammad\.gemini\antigravity\scratch\socialmedia-manager\js\app.js"
$text = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)

# Find all occurrences of "openPostPreviewModal(id"
$pattern = '(?s)\r?\n  openPostPreviewModal\(id, initialSlideIndex = 0\) \{.*?  changePreviewSlide\(id, delta\) \{.*?\}\,\r?\n'
$matches = [System.Text.RegularExpressions.Regex]::Matches($text, $pattern)
Write-Output "Found $($matches.Count) matches."

if ($matches.Count -eq 4) {
    # Keep the first match, remove matches 1, 2, 3 (0-indexed)
    $sb = New-Object System.Text.StringBuilder
    $lastIndex = 0
    # First match: keep it
    $m0 = $matches[0]
    [void]$sb.Append($text.Substring(0, $m0.Index + $m0.Length))
    $lastIndex = $m0.Index + $m0.Length

    # Matches 1, 2, 3: skip them
    for ($i = 1; $i -lt 4; $i++) {
        $m = $matches[$i]
        [void]$sb.Append($text.Substring($lastIndex, $m.Index - $lastIndex))
        $lastIndex = $m.Index + $m.Length
    }
    # Append the rest
    [void]$sb.Append($text.Substring($lastIndex))
    $newText = $sb.ToString()
    [System.IO.File]::WriteAllText($path, $newText, [System.Text.Encoding]::UTF8)
    Write-Output "Cleaned up duplicates! New text length: $($newText.Length)"
}
