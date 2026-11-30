$files = @(
    "C:\Users\Muhammad\.gemini\antigravity\scratch\socialmedia-manager\js\app.js",
    "C:\Users\Muhammad\.gemini\antigravity\scratch\socialmedia-manager\js\views\accounts.js",
    "C:\Users\Muhammad\.gemini\antigravity\scratch\socialmedia-manager\js\views\approvals.js"
)

foreach ($f in $files) {
    if (Test-Path $f) {
        $info = Get-Item $f
        Write-Host "[OK] $($info.Name) - $($info.Length) bytes" -ForegroundColor Green
    } else {
        Write-Host "[FAIL] Missing: $f" -ForegroundColor Red
    }
}

# If node is installed, test syntax
$nodeCmd = Get-Command node -ErrorAction SilentlyContinue
if ($nodeCmd) {
    foreach ($f in $files) {
        $check = node -c $f 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Host "[JS SYNTAX CLEAN] $($f)" -ForegroundColor Green
        } else {
            Write-Host "[JS SYNTAX ERROR] $($f): $check" -ForegroundColor Red
        }
    }
}
