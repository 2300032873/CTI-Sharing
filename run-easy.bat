@echo off
echo ========================================
echo CTI Exchange - Easy Startup Script
echo ========================================
echo.

REM Check if node_modules exists
if not exist "node_modules" (
    echo Installing root dependencies...
    call npm install
    echo.
)

if not exist "frontend\node_modules" (
    echo Installing frontend dependencies...
    cd frontend
    call npm install
    cd ..
    echo.
)

echo Starting services one by one...
echo.

echo 1. Starting Blockchain Node (this will open in new window)...
start "Blockchain" cmd /k "npm run chain"

echo Waiting 10 seconds for blockchain to start...
timeout /t 10 /nobreak >nul

echo 2. Deploying Smart Contract (this will open in new window)...
start "Deploy" cmd /k "npm run deploy"

echo Waiting 5 seconds for deployment...
timeout /t 5 /nobreak >nul

echo 3. Starting Backend Server (this will open in new window)...
start "Backend" cmd /k "npm run backend"

echo Waiting 3 seconds for backend...
timeout /t 3 /nobreak >nul

echo 4. Starting Frontend (this will open in new window)...
start "Frontend" cmd /k "npm run frontend"

echo.
echo ========================================
echo ALL SERVICES STARTED!
echo ========================================
echo.
echo Frontend: http://localhost:3000
echo Backend:  http://localhost:4000
echo Blockchain: http://localhost:8545
echo.
echo Wait 30 seconds for all services to fully start
echo Then open http://localhost:3000 in your browser
echo.
echo Press any key to close this window...
pause >nul
