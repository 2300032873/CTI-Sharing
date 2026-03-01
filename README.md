# CTI Exchange - Trust but Verify

A full-stack blockchain-based Cyber Threat Intelligence (CTI) Exchange web application that enables secure sharing and validation of threat intelligence among consortium members using smart contracts.

## 🚀 Features

- **Blockchain-Powered Registry**: Immutable threat intelligence storage on Ethereum
- **Consortium Access Control**: Role-based permissions for trusted members
- **Real-time Validation**: Peer validation system with reputation scoring
- **Live SOC Dashboard**: Real-time threat detection and alerting
- **Smart Contract Integration**: Full transparency and auditability
- **Modern UI/UX**: Dark theme with cyber-inspired design

## 🏗️ Architecture

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Frontend      │    │    Backend      │    │   Blockchain    │
│   (React/Vite)  │◄──►│  (Express.js)   │◄──►│  (Hardhat)      │
│                 │    │                 │    │                 │
│ • Registry UI   │    │ • REST API      │    │ • CTIRegistry   │
│ • SOC Dashboard │    │ • Contract Int. │    │   Smart Contract│
│ • Reputation    │    │ • Data Caching  │    │ • Local Node    │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

## 🛠️ Tech Stack

### Frontend
- **React 18** with Vite
- **Tailwind CSS** for styling
- **React Query** for data fetching
- **React Router** for navigation
- **Ethers.js** for blockchain interaction
- **Google Fonts**: JetBrains Mono & Space Grotesk

### Backend
- **Node.js** with Express
- **Ethers.js** for smart contract interaction
- **CORS** enabled for frontend integration
- RESTful API architecture

### Blockchain
- **Solidity 0.8.19** smart contract
- **Hardhat** development framework
- **Local Ethereum node** for testing
- **Gas-optimized** contract design

## 📋 Prerequisites

- Node.js 16+ and npm
- Git
- MetaMask browser extension (optional for wallet features)

## 🚀 Quick Start

### 1. Clone and Install Dependencies

```bash
git clone <repository-url>
cd cti-exchange
npm install
```

### 2. Start the Blockchain Node

```bash
npm run chain
```

This starts a local Hardhat node at `http://127.0.0.1:8545` with pre-funded test accounts.

### 3. Deploy Smart Contract

In a new terminal, deploy the contract and seed data:

```bash
npm run deploy
```

This will:
- Compile and deploy the CTIRegistry contract
- Add consortium members (CrowdStrike, Palo Alto, etc.)
- Seed the blockchain with sample IoCs
- Save deployment info to `deployments/CTIRegistry.json`

### 4. Start the Backend Server

In another terminal:

```bash
npm run backend
```

The API server starts at `http://localhost:4000` with endpoints:
- `GET /api/iocs` - Fetch all IoCs
- `POST /api/iocs` - Publish new IoC
- `POST /api/iocs/:id/validate` - Validate IoC
- `GET /api/members` - Get consortium members
- `GET /api/alerts` - Get security alerts

### 5. Start the Frontend

In another terminal:

```bash
npm run frontend
```

The web application will be available at `http://localhost:3000`.

### 6. All-in-One Development

For convenience, you can run all services simultaneously:

```bash
npm run dev
```

This uses `concurrently` to start the blockchain, deploy contract, run backend, and serve frontend.

## 📱 Application Pages

### 1. Chain Registry (`/registry`)
- Browse and filter threat intelligence blocks
- View detailed IoC information
- Validate indicators and report false positives
- Add new IoCs to the blockchain

### 2. SOC Dashboard (`/dashboard`)
- Real-time alert feed with live updates
- Severity distribution charts
- IoC type breakdown
- Active campaign tracking

### 3. Reputation (`/reputation`)
- Consortium member leaderboard
- Reputation scoring rules
- Tier distribution (Platinum, Gold, Silver)
- System integrity metrics

### 4. Smart Contract (`/contract`)
- Full contract source code with syntax highlighting
- Technical specifications
- Key features documentation
- Copy source functionality

### 5. Live Demo (`/demo`)
- Interactive threat detection simulation
- Architecture flow visualization
- Terminal output with step-by-step process
- Real-time blockchain integration demo

## 🔧 Smart Contract Details

### CTIRegistry Contract

**Key Features:**
- Immutable IoC storage with cryptographic linking
- Consortium-based access control
- Reputation system with scoring rules
- Event emission for real-time updates

**Core Functions:**
- `publishIoC()` - Add new threat intelligence
- `validateIoC()` - Peer validation mechanism
- `reportFalsePositive()` - Quality control
- `addMember()`/`removeMember()` - Consortium management

**Reputation Rules:**
- Publish IoC: +2 points
- Peer validates your IoC: +3 points
- You validate peer IoC: +1 point
- False positive reported: -5 points

## 🧪 Test Accounts

The deployment script uses these Hardhat test accounts:

| Account | Address | Member | Initial Rep |
|---------|---------|--------|-------------|
| Owner | 0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266 | - | - |
| CrowdStrike | 0x70997970C51812dc3A010C7d01b50e0d17dc79C8 | ✅ | 50 |
| Palo Alto | 0x3C44CdDdB6a900fa2b585dd299e03d12FA4293BC | ✅ | 50 |
| Mandiant | 0x90F79bf6EB2c4f870365E785982E1f101E93b906 | ✅ | 50 |
| Recorded Future | 0x15d34AAf54267DB7D7c367839AAf71A00a2C6A65 | ✅ | 50 |
| IBM X-Force | 0x9965507D1a55bc2625f5296C0a32e8E7B0a3f9A6 | ✅ | 50 |
| MISP Community | 0x976EA74026E726554dB657fA54763abd0C3a0aa9 | ✅ | 50 |

## 🎨 UI Components

### Design System
- **Color Palette**: Dark cyber theme with red/critical accents
- **Typography**: Space Grotesk (display) + JetBrains Mono (code)
- **Animations**: Smooth transitions, pulse effects, scan lines
- **Responsive**: Mobile-first design with collapsible navigation

### Key Components
- `Navbar` - Navigation with live chain status
- `StatCard` - Metrics display with trend indicators
- `BlockCard` - IoC block preview with severity indicators
- `BlockDetail` - Detailed IoC information and actions
- `AlertFeed` - Real-time security alerts
- `ReputationBar` - Member reputation visualization

## 🔌 API Endpoints

### IoC Management
```
GET    /api/iocs              # Get all IoCs
GET    /api/iocs/:id          # Get specific IoC
POST   /api/iocs              # Publish new IoC
POST   /api/iocs/:id/validate # Validate IoC
POST   /api/iocs/:id/report   # Report false positive
GET    /api/iocs/search       # Search IoCs with filters
```

### Member Management
```
GET    /api/members           # Get all consortium members
GET    /api/members/:address  # Get specific member
POST   /api/members           # Add member (owner only)
DELETE /api/members/:address  # Remove member (owner only)
```

### Alerts
```
GET    /api/alerts            # Get security alerts
GET    /api/alerts/stats      # Get alert statistics
```

## 🛡️ Security Features

- **Consortium Access**: Only authorized members can publish IoCs
- **Cryptographic Integrity**: Each block references previous hash
- **Reputation System**: Quality control through community validation
- **False Positive Reporting**: Mechanism for correcting bad intel
- **Immutable Audit Trail**: All actions recorded on blockchain

## 📊 Monitoring

The application includes real-time monitoring features:
- Chain status indicator in navbar
- Live alert feed with automatic updates
- Reputation score tracking
- System integrity metrics

## 🐛 Troubleshooting

### Common Issues

**MetaMask Connection Issues:**
1. Ensure MetaMask is installed and unlocked
2. Switch to localhost network (Chain ID: 1337)
3. Add localhost network if not present:
   - Network Name: Hardhat Localhost
   - RPC URL: http://127.0.0.1:8545
   - Chain ID: 1337
   - Currency Symbol: ETH

**Contract Not Found:**
1. Ensure blockchain node is running (`npm run chain`)
2. Deploy contract (`npm run deploy`)
3. Check `deployments/CTIRegistry.json` exists

**Backend Connection Issues:**
1. Verify backend is running on port 4000
2. Check blockchain node is accessible
3. Ensure contract is deployed and ABI is correct

**Frontend Build Issues:**
1. Clear node_modules and reinstall: `rm -rf node_modules package-lock.json && npm install`
2. Check for port conflicts (frontend uses 3000)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/amazing-feature`
3. Commit changes: `git commit -m 'Add amazing feature'`
4. Push to branch: `git push origin feature/amazing-feature`
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Hardhat team for the excellent development framework
- Ethers.js for seamless blockchain interaction
- Tailwind CSS for the utility-first CSS framework
- React Query for server state management
- All the open-source projects that made this possible

---

**Built with ❤️ for the cybersecurity community**
