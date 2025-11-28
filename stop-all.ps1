Write-Host "Stopping State Counter Analytics..." -ForegroundColor Yellow
Write-Host ""

# Stop Python processes (Backend)
Write-Host "Stopping Backend (Python)..." -ForegroundColor Cyan
Get-Process | Where-Object {$_.ProcessName -eq "python" -and $_.MainWindowTitle -like "*uvicorn*"} | Stop-Process -Force
Start-Sleep -Seconds 1

# Stop Node processes (Frontend)
Write-Host "Stopping Frontend (Node)..." -ForegroundColor Cyan
Get-Process | Where-Object {$_.ProcessName -eq "node" -and $_.MainWindowTitle -like "*vite*"} | Stop-Process -Force
Start-Sleep -Seconds 1

Write-Host ""
Write-Host "✓ All servers stopped!" -ForegroundColor Green
Write-Host ""
Write-Host "To start again, run: .\start.ps1" -ForegroundColor Gray
