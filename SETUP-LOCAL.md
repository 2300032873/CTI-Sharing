# Local Setup Guide for CTI Exchange

## 🚀 Quick Start for Local Development

### Prerequisites
- Node.js 16+ installed
- Git for cloning (if needed)
- Windows PowerShell or Command Prompt

### Option 1: Automated Setup (Recommended)

#### Using PowerShell Script
```powershell
# Navigate to project directory
cd "c:/Users/shiva/OneDrive/skill palvar"

# Run the setup script
.\start.ps1
```

#### Using Batch File
```cmd
# Navigate to project directory
cd "c:/Users/shiva/OneDrive/skill palvar"

# Run the batch file
start.bat
```

### Option 2: Manual Setup

#### Step 1: Install Dependencies
```powershell
# Install root dependencies
npm install

# Install frontend dependencies
cd frontend
npm install
cd ..
```

#### Step 2: Start Services Sequentially

**Terminal 1 - Blockchain Node:**
```powershell
npm run chain
```
Wait for the blockchain to start (you'll see "Started HTTP and WebSocket JSON-RPC server")

**Terminal 2 - Contract Deployment:**
```powershell
npm run deploy
```
Wait for deployment to complete (you'll see "Deployment and seeding complete!")

**Terminal 3 - Backend Server:**
```powershell
npm run backend
```
Wait for backend to start (you'll see "CTI Exchange API server running on port 4000")

**Terminal 4 - Frontend:**
```powershell
npm run frontend
```

### Access Points

Once all services are running:

- **Frontend Application**: http://localhost:3000
- **Backend API**: http://localhost:4000
- **Blockchain Node**: http://localhost:8545
- **API Health Check**: http://localhost:4000/health

### Troubleshooting

#### PowerShell Execution Policy Error
If you get execution policy errors:
```powershell
# Allow scripts for current session
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process

# Or run this command once:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

#### Port Already in Use
If ports are already in use:
```powershell
# Find process using port 3000
netstat -ano | findstr :3000

# Kill the process (replace PID with actual process ID)
taskkill /PID <PID> /F
```

#### Node.js Not Found
1. Download Node.js from https://nodejs.org/
2. Install and restart your terminal
3. Verify installation: `node --version`

#### Dependencies Not Installing
```powershell
# Clear npm cache
npm cache clean --force

# Delete node_modules and package-lock.json
Remove-Item -Recurse -Force node_modules
Remove-Item package-lock.json

# Reinstall
npm install
```

### Development Workflow

1. **Make changes to code**
2. **Frontend**: Hot reload will automatically update the browser
3. **Backend**: Restart the backend server manually
4. **Smart Contract**: Redeploy if you make changes to the contract

### Database Information

This application uses **blockchain as the database**:
- No traditional database required
- All data is stored on the local Hardhat blockchain
- Smart contract handles all data operations
- Data persists as long as the blockchain node is running

### Test Accounts

The deployment script creates these test accounts:
- **Owner**: 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266
- **CrowdStrike**: 0x70997970C51812dc3A010C7d01b50e0d17dc79C8
- **Palo Alto**: 0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC
- **Mandiant**: 0x90F79bf6EB2c4f870365E785982E1f101E93b906
- And more...

All accounts are pre-funded with 10000 ETH for testing.

### Verification

To verify everything is working:

1. Open http://localhost:3000 in your browser
2. You should see the CTI Exchange application
3. Check the "Chain Registry" page - it should show 8 IoCs
4. Check the "SOC Dashboard" - it should show alerts and statistics
5. Check the "Reputation" page - it should show consortium members

### Stopping the Application

To stop all services:
1. Close all terminal windows (Ctrl+C in each)
2. Or close the PowerShell window running the automated script

### Next Steps

Once running locally:
1. Explore the different pages and features
2. Try adding new IoCs through the Registry page
3. Watch the Live Demo to see the system in action
4. Examine the smart contract code on the Smart Contract page

---

**Need Help?** Check the main README.md for detailed documentation.
