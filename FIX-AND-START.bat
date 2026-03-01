@echo off
echo ========================================
echo CTI Exchange - Fix and Start
echo ========================================
echo.

echo Step 1: Fixing PowerShell execution policy...
powershell -Command "Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force"

echo.
echo Step 2: Installing dependencies...
echo This will take a few minutes...
echo.

REM Try using npm.cmd instead of npm
echo Installing root dependencies...
call npm.cmd install
if errorlevel 1 (
    echo Trying alternative method...
    call "C:\Program Files\nodejs\npm.cmd" install
)

echo.
echo Installing frontend dependencies...
cd frontend
call npm.cmd install
if errorlevel 1 (
    echo Trying alternative method...
    call "C:\Program Files\nodejs\npm.cmd" install
)
cd ..

echo.
echo Step 3: Starting services...
echo.

REM Start blockchain
echo Starting blockchain node...
start "Blockchain" cmd /k "npm.cmd run chain"

echo Waiting 15 seconds...
timeout /t 15 /nobreak >nul

REM Deploy contract
echo Deploying contract...
start "Deploy" cmd /k "npm.cmd run deploy"

echo Waiting 10 seconds...
timeout /t 10 /nobreak >nul

REM Start backend
echo Starting backend...
start "Backend" cmd /k "npm.cmd run backend"

echo Waiting 5 seconds...
timeout /t 5 /nobreak >nul

REM Start frontend
echo Starting frontend...
start "Frontend" cmd /k "npm.cmd run frontend"

echo.
echo ========================================
echo SETUP COMPLETE!
echo ========================================
echo.
echo All services are starting...
echo Open http://localhost:3000 in 30 seconds
echo.
echo Services:
echo - Frontend: http://localhost:3000
echo - Backend:  http://localhost:4000  
echo - Blockchain: http://localhost:8545
echo.
echo Keep all windows open!
echo Press any key to exit...
pause >nul
