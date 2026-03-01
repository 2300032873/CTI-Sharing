@echo off
echo Starting CTI Exchange - Trust but Verify
echo =====================================
echo.

echo Step 1: Installing dependencies...
call npm install
cd frontend
call npm install
cd ..

echo.
echo Step 2: Starting all services...
echo This will open multiple terminal windows:
echo - Blockchain Node (Hardhat)
echo - Backend Server (Express)
echo - Frontend (Vite)
echo.

echo Starting Blockchain Node...
start "Blockchain Node" cmd /k "npm run chain"

echo Waiting for blockchain to start...
timeout /t 10 /nobreak >nul

echo Deploying smart contract...
start "Contract Deployment" cmd /k "npm run deploy"

echo Waiting for deployment...
timeout /t 5 /nobreak >nul

echo Starting Backend Server...
start "Backend Server" cmd /k "npm run backend"

echo Waiting for backend...
timeout /t 3 /nobreak >nul

echo Starting Frontend...
start "Frontend" cmd /k "npm run frontend"

echo.
echo =====================================
echo All services are starting!
echo.
echo Access the application at:
echo - Frontend: http://localhost:3000
echo - Backend API: http://localhost:4000
echo - Blockchain: http://localhost:8545
echo.
echo Press any key to exit...
pause >nul
