## 🧠 Overview

**FundMe** is a simple decentralized application (dApp) that allows:
- Users to fund the contract with a minimum amount (in USD via price feeds)
- The owner to withdraw the collected funds
- Integration with Chainlink Price Feeds for real-world ETH → USD conversion


This project uses:
- Solidity basics & best practices
- Foundry testing and scripting
- Price feed oracles
- Access control & modifiers
- Deployment pipelines

## 🚀 Technologies

| Category | Tool |
|----------|------|
| Language | Solidity |
| Framework | Foundry |
| Testing | Forge |
| Oracles | Chainlink Price Feeds |
| Deployment | Foundry Scripts |

---

## ✅ Features

- ⛓️ **Decentralized fund collection**
- 💰 Minimum ETH contribution (based on USD via oracle)
- 🔐 Owner-only withdrawal
- 🧪 Comprehensive unit tests
- 📈 Price feed integration

Usage
🧾 Interacting with Contract

After deployment, you can:

🟢 Call fund() with ETH

👤 Only the contract deployer can call withdraw()

Example:

forge script script/FundMe.s.sol --fork-url <RPC_URL> --broadcast

Project Structure
├── src/
│   ├── FundMe.sol
│   └── HelperConfig.sol
├── test/
│   ├── FundMe.t.sol
│   └── HelperConfig.t.sol
├── script/
│   └── FundMe.s.sol
├── foundry.toml
├── README.md