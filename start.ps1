# CTI Exchange Startup Script
Write-Host "Starting CTI Exchange - Trust but Verify" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Check if Node.js is installed
try {
    $nodeVersion = node --version
    Write-Host "Node.js version: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "Error: Node.js is not installed or not in PATH" -ForegroundColor Red
    Write-Host "Please install Node.js from https://nodejs.org/" -ForegroundColor Yellow
    exit 1
}

# Check if npm is available
try {
    $npmVersion = npm --version
    Write-Host "npm version: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "Error: npm is not available" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 1: Installing dependencies..." -ForegroundColor Yellow

# Install root dependencies
Write-Host "Installing root dependencies..." -ForegroundColor Gray
npm install

# Install frontend dependencies
Write-Host "Installing frontend dependencies..." -ForegroundColor Gray
Set-Location frontend
npm install
Set-Location ..

Write-Host ""
Write-Host "Step 2: Starting all services..." -ForegroundColor Yellow
Write-Host "This will open multiple PowerShell windows:" -ForegroundColor Gray

# Function to start service in new window
function Start-Service($title, $command) {
    Write-Host "Starting $title..." -ForegroundColor Gray
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "Write-Host '$title' -ForegroundColor Cyan; Write-Host '====================' -ForegroundColor Cyan; $command"
}

# Start services with delays
Start-Service "Blockchain Node" "npm run chain"
Write-Host "Waiting for blockchain to start..." -ForegroundColor Gray
Start-Sleep -Seconds 10

Start-Service "Contract Deployment" "npm run deploy"
Write-Host "Waiting for deployment..." -ForegroundColor Gray
Start-Sleep -Seconds 5

Start-Service "Backend Server" "npm run backend"
Write-Host "Waiting for backend..." -ForegroundColor Gray
Start-Sleep -Seconds 3

Start-Service "Frontend" "npm run frontend"

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "All services are starting!" -ForegroundColor Green
Write-Host ""
Write-Host "Access the application at:" -ForegroundColor Yellow
Write-Host "- Frontend: http://localhost:3000" -ForegroundColor White
Write-Host "- Backend API: http://localhost:4000" -ForegroundColor White
Write-Host "- Blockchain: http://localhost:8545" -ForegroundColor White
Write-Host ""
Write-Host "The application will be available in a few seconds." -ForegroundColor Green
Write-Host "Keep this window open to see the logs." -ForegroundColor Gray
Write-Host ""
Write-Host "Press Ctrl+C to stop all services" -ForegroundColor Yellow

# Keep the script running
try {
    while ($true) {
        Start-Sleep -Seconds 1
    }
} catch {
    Write-Host ""
    Write-Host "Stopping services..." -ForegroundColor Yellow
    Write-Host "Please close the other windows manually." -ForegroundColor Gray
}
