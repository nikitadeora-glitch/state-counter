@echo off
echo.
echo ========================================
echo   State Counter Analytics - Status
echo ========================================
echo.

echo Checking Backend (Port 8000)...
curl -s http://127.0.0.1:8000/health >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Backend is running
) else (
    echo [X] Backend is NOT running
)

echo.
echo Checking Frontend (Port 3000)...
curl -s http://localhost:3000 >nul 2>&1
if %errorlevel% equ 0 (
    echo [OK] Frontend is running on port 3000
) else (
    echo [X] Frontend is NOT running on port 3000
    echo     Checking port 3001...
    curl -s http://localhost:3001 >nul 2>&1
    if %errorlevel% equ 0 (
        echo [OK] Frontend is running on port 3001
    ) else (
        echo [X] Frontend is NOT running
    )
)

echo.
echo ========================================
echo   Access URLs:
echo ========================================
echo   Backend:  http://127.0.0.1:8000
echo   API Docs: http://127.0.0.1:8000/docs
echo   Frontend: http://localhost:3000
echo ========================================
echo.
pause
