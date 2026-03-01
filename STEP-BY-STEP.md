# STEP-BY-STEP STARTUP GUIDE

## 🚀 Start the CTI Exchange Application

Follow these steps exactly to get the application running locally.

### STEP 1: Install Dependencies

Open Command Prompt or PowerShell and run:

```cmd
cd "c:/Users/shiva/OneDrive/skill palvar"
npm install
```

Wait for this to complete, then:

```cmd
cd frontend
npm install
cd ..
```

### STEP 2: Start Blockchain Node

Open a NEW Command Prompt window and run:

```cmd
cd "c:/Users/shiva/OneDrive/skill palvar"
npm run chain
```

You should see output like:
```
Started HTTP and WebSocket JSON-RPC server at http://127.0.0.1:8545/
```

**KEEP THIS WINDOW OPEN** - This is your database!

### STEP 3: Deploy Smart Contract

Open another NEW Command Prompt window and run:

```cmd
cd "c:/Users/shiva/OneDrive/skill palvar"
npm run deploy
```

You should see output like:
```
Deploying CTIRegistry...
CTIRegistry deployed to: 0x5FbDB2315678afecb367f032d93F642f64180aa3
Deployment and seeding complete!
```

### STEP 4: Start Backend Server

Open another NEW Command Prompt window and run:

```cmd
cd "c:/Users/shiva/OneDrive/skill palvar"
npm run backend
```

You should see output like:
```
CTI Exchange API server running on port 4000
Contract loaded at 0x5FbDB2315678afecb367f032d93F642f64180aa3
```

### STEP 5: Start Frontend

Open another NEW Command Prompt window and run:

```cmd
cd "c:/Users/shiva/OneDrive/skill palvar"
npm run frontend
```

You should see output like:
```
  VITE v4.5.0  ready in 500 ms
  ➜  Local:   http://localhost:3000/
```

### STEP 6: Access the Application

Open your web browser and go to:
**http://localhost:3000**

You should see the CTI Exchange application!

---

## 🛠️ TROUBLESHOOTING

### If you see "localhost refused connection":

1. Make sure ALL FOUR command prompt windows are still open
2. Check that each window shows the expected output from above
3. Wait 30 seconds after starting the frontend before accessing

### If npm install fails:

1. Make sure Node.js is installed: `node --version`
2. Try: `npm cache clean --force`
3. Delete node_modules folder and try again

### If blockchain doesn't start:

1. Make sure port 8545 is not in use
2. Try restarting your computer
3. Check if Node.js is properly installed

### If frontend shows errors:

1. Check the frontend terminal window for error messages
2. Make sure the backend is running first
3. Try refreshing the browser after 30 seconds

---

## ✅ SUCCESS INDICATORS

You'll know it's working when:

1. **Blockchain Window**: Shows "Started HTTP and WebSocket JSON-RPC server"
2. **Deploy Window**: Shows "Deployment and seeding complete!"
3. **Backend Window**: Shows "CTI Exchange API server running on port 4000"
4. **Frontend Window**: Shows "Local: http://localhost:3000/"
5. **Browser**: Shows the CTI Exchange web application

---

## 🎯 QUICK TEST

Once running, test these URLs:

- http://localhost:3000 - Should show the main application
- http://localhost:4000/health - Should show {"status":"ok"}
- http://localhost:8545 - Should show Ethereum JSON-RPC info

If all three work, your setup is successful!
