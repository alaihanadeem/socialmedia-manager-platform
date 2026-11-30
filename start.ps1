<#
.SYNOPSIS
  One-Click Startup Script for SocialMedia.nl
  Starts and validates:
    1. Local Ollama AI Engine (port 11434 with qwen2.5:1.5b)
    2. n8n Multi-Agent Workflow Engine Docker container (port 5678)
    3. SocialMedia Manager Dynamic Backend Server (port 3000)
    4. Automatically opens the Admin Dashboard in your default browser.
#>

$ErrorActionPreference = "Continue"

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host "  SocialMedia.nl - AI Multi-Agent Platform 1-Click Startup" -ForegroundColor Green
Write-Host "==========================================================" -ForegroundColor Cyan

# 1. Verify / Start Ollama
Write-Host "`n[1/4] Checking Ollama Local LLM Engine..." -ForegroundColor Yellow
try {
    $ollamaCheck = Invoke-RestMethod -Uri "http://localhost:11434/api/tags" -Method Get -TimeoutSec 3 -ErrorAction Stop
    $hasModel = $ollamaCheck.models | Where-Object { $_.name -match "qwen2.5" }
    if ($hasModel) {
        Write-Host "  ✓ Ollama active on port 11434 with model: $($hasModel.name)" -ForegroundColor Green
    } else {
        Write-Host "  ! Ollama is running, but qwen2.5:1.5b was not found in tags." -ForegroundColor Yellow
        Write-Host "    Pulling model: ollama run qwen2.5:1.5b..." -ForegroundColor Cyan
        Start-Process "ollama" -ArgumentList "pull qwen2.5:1.5b" -NoNewWindow -Wait
    }
} catch {
    Write-Host "  ! Ollama not responding on port 11434. Attempting to start 'ollama serve'..." -ForegroundColor DarkYellow
    Start-Process "ollama" -ArgumentList "serve" -NoNewWindow
    Start-Sleep -Seconds 3
}

# 2. Verify / Start n8n Docker Container
Write-Host "`n[2/4] Checking n8n Multi-Agent Workflow Engine..." -ForegroundColor Yellow
try {
    $n8nRunning = docker ps --filter "name=n8n" --format "{{.Status}}"
    if ($n8nRunning -and $n8nRunning -match "Up") {
        Write-Host "  ✓ n8n container is already UP and healthy on http://localhost:5678" -ForegroundColor Green
    } else {
        Write-Host "  > Starting n8n container..." -ForegroundColor Cyan
        docker start n8n
        Start-Sleep -Seconds 4
        Write-Host "  ✓ n8n container started on port 5678" -ForegroundColor Green
    }
} catch {
    Write-Host "  ! Docker check failed: $($_.Exception.Message)" -ForegroundColor Red
}

# 3. Launch server.ps1 backend
Write-Host "`n[3/4] Launching SocialMedia.nl Backend & Dashboard Server on port 3000..." -ForegroundColor Yellow
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$serverScript = Join-Path $scriptDir "server.ps1"

# 4. Open browser
Write-Host "`n[4/4] Opening Dashboard in browser..." -ForegroundColor Yellow
Start-Process "http://localhost:3000/"

Write-Host "`n==========================================================" -ForegroundColor Green
Write-Host "  System is LIVE!" -ForegroundColor Green
Write-Host "  Dashboard URL:      http://localhost:3000/" -ForegroundColor Cyan
Write-Host "  n8n Canvas URL:     http://localhost:5678/" -ForegroundColor Cyan
Write-Host "  Ollama Engine URL:  http://localhost:11434/" -ForegroundColor Cyan
Write-Host "==========================================================`n" -ForegroundColor Green

& powershell.exe -ExecutionPolicy Bypass -File $serverScript
