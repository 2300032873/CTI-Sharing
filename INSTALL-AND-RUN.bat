@echo off
echo ========================================
echo CTI Exchange - Install and Run
echo ========================================
echo.

echo Step 1: Installing dependencies...
echo This may take a few minutes...
echo.

REM Install root dependencies
echo Installing root dependencies...
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install root dependencies
    echo Make sure Node.js is installed and try again
    pause
    exit /b 1
)

REM Install frontend dependencies
echo Installing frontend dependencies...
cd frontend
call npm install
if errorlevel 1 (
    echo ERROR: Failed to install frontend dependencies
    pause
    exit /b 1
)
cd ..

echo.
echo Step 2: All dependencies installed successfully!
echo.
echo Now starting all services...
echo.

REM Start blockchain
echo Starting blockchain node...
start "Blockchain Node" cmd /k "cd /d %cd% && npm run chain"

echo Waiting 15 seconds for blockchain to start...
timeout /t 15 /nobreak >nul

REM Deploy contract
echo Deploying smart contract...
start "Contract Deploy" cmd /k "cd /d %cd% && npm run deploy"

echo Waiting 10 seconds for deployment...
timeout /t 10 /nobreak >nul

REM Start backend
echo Starting backend server...
start "Backend Server" cmd /k "cd /d %cd% && npm run backend"

echo Waiting 5 seconds for backend...
timeout /t 5 /nobreak >nul

REM Start frontend
echo Starting frontend...
start "Frontend" cmd /k "cd /d %cd% && npm run frontend"

echo.
echo ========================================
echo ALL SERVICES STARTING!
echo ========================================
echo.
echo Please wait 30 seconds for all services to fully start
echo Then open your browser and go to:
echo.
echo http://localhost:3000
echo.
echo The following services are running:
echo - Frontend: http://localhost:3000
echo - Backend:  http://localhost:4000
echo - Blockchain: http://localhost:8545
echo.
echo Keep all command windows open for the app to work
echo.
echo Press any key to exit this setup...
pause >nul
