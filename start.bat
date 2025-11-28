@echo off
echo Starting State Counter Analytics...
echo.

echo [1/2] Starting Backend Server...
start "Backend API" cmd /k "cd backend && python -m uvicorn main:app --reload"
timeout /t 3 /nobreak >nul

echo [2/2] Starting Frontend Server...
start "Frontend Dashboard" cmd /k "cd frontend && npm run dev"

echo.
echo ========================================
echo   State Counter Analytics Started!
echo ========================================
echo.
echo Backend API: http://127.0.0.1:8000
echo API Docs:    http://127.0.0.1:8000/docs
echo Frontend:    http://localhost:3000
echo.
echo Press any key to stop all servers...
pause >nul

taskkill /FI "WindowTitle eq Backend API*" /T /F
taskkill /FI "WindowTitle eq Frontend Dashboard*" /T /F
