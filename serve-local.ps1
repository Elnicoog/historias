# Serve the current directory and optionally open a public tunnel
# Usage:
# 1) Run `powershell -ExecutionPolicy Bypass -File .\serve-local.ps1`
#
# This script tries to start a local static server using available tools:
# - If Python is installed: uses `python -m http.server 8000`
# - If Node is installed: uses `npx http-server -p 8000`
# After the local server is running you can create a public tunnel (optional):
# - With localtunnel (no install when using npx): `npx localtunnel --port 8000`
# - With ngrok (requires ngrok account and ngrok installed): `ngrok http 8000`
#
# Note: this script does not install external tools. It only tries to run them
# if they exist on your system. If you need help installing Node/Python/ngrok,
# follow the README-share.md instructions.

param(
    [int]$Port = 8000
)

Write-Host "Serving folder: $PWD" -ForegroundColor Cyan

# Try Python
try{
    $py = Get-Command python -ErrorAction Stop
    Write-Host "Starting Python HTTP server on port $Port..." -ForegroundColor Green
    Start-Process -NoNewWindow -FilePath python -ArgumentList "-m", "http.server", "$Port"
    Write-Host "Python server started. Open http://localhost:$Port" -ForegroundColor Green
    exit 0
} catch {}

# Try py launcher
try{
    $pylauncher = Get-Command py -ErrorAction Stop
    Write-Host "Starting Python (py) HTTP server on port $Port..." -ForegroundColor Green
    Start-Process -NoNewWindow -FilePath py -ArgumentList "-3", "-m", "http.server", "$Port"
    Write-Host "Python server started. Open http://localhost:$Port" -ForegroundColor Green
    exit 0
} catch {}

# Try npx http-server
try{
    $npx = Get-Command npx -ErrorAction Stop
    Write-Host "Starting http-server via npx on port $Port..." -ForegroundColor Green
    Start-Process -NoNewWindow -FilePath npx -ArgumentList "http-server","-p", "$Port"
    Write-Host "http-server started. Open http://localhost:$Port" -ForegroundColor Green
    exit 0
} catch {}

Write-Host "No supported server tool found (Python or npx)." -ForegroundColor Yellow
Write-Host "Install Python 3 or Node.js (with npx) and re-run this script." -ForegroundColor Yellow
Write-Host "See README-share.md for publishing options and tunnel commands." -ForegroundColor Yellow
