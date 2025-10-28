# 🏦 KipuBank

A simple **decentralized bank smart contract**, developed in **Solidity**, that allows users to **deposit** ETH and the **owner** to perform **controlled withdrawals**.

---

## 🚀 Features

- **Deposit (payable)**: Any account can send ETH and increase its balance.  
- **Balance query (view)**: Anyone can check their own balance.  
- **Withdrawal (owner only)**: The contract owner can transfer funds from specific accounts.  
- **Custom errors**: Reduce gas costs and make the code more secure.  
- **Events**: Log all transactions for transparency and auditing.

---

## 🧠 Structure

| Type | Example in contract |
|------|----------------------|
| Immutable variable | `owner` |
| Constant variable | `MIN_DEPOSIT` |
| Storage variable | `balances` |
| Mapping | `mapping(address => uint256)` |
| Events | `Deposit`, `Withdraw` |
| Custom errors | `NotOwner`, `ZeroAmount`, `InsufficientBalance`, `BelowMinimumDeposit` |
| Constructor | Defines the owner |
| Modifier | `onlyOwner()` |
| External payable function | `deposit()` |
| Private function | `_withdraw()` |
| External view function | `getBalance()` |

---

## ⚙️ How to Test on Remix

### 1. Open Remix IDE  
👉 [https://remix.ethereum.org](https://remix.ethereum.org)

### 2. Create the file
- In the left panel, click **File Explorer**.  
- Create a new folder `/contracts`.  
- Inside it, create a file named **`KipuBank.sol`**.  
- Paste the contract code there.

### 3. Compile
- Go to the **Solidity Compiler** tab (diamond icon).  
- Select compiler version **0.8.26**.  
- Click **Compile KipuBank.sol**.

### 4. Deploy
- Open **Deploy & Run Transactions** (Ethereum icon).  
- In “Environment”, select:  
  - `Remix VM (for local tests)` or  
  - `Injected Provider (Metamask)` for a **real testnet** (e.g., Sepolia).  
- Click **Deploy** and confirm the transaction in Metamask.

### 5. Interact
After deployment:
- Use the **deposit** button (sending some ETH).  
- Call **getBalance(address)** to check a balance.  
- (Only the owner) can use **ownerWithdraw(address, amount)**.

---

## 🧱 Deployed Contract

- **Network:** Sepolia Testnet  
- **Address:** `0x05382c51d1da2e335331ac3950f4bc1c71fe6b83`  
- **Verified on:** [Etherscan Sepolia](https://sepolia.etherscan.io/address/0x05382c51d1da2e335331ac3950f4bc1c71fe6b83)

---

## 🔐 Security Notes

- Never send real funds (mainnet) during testing.  
- Always use **testnets** such as Goerli or Sepolia.  
- The owner has withdrawal privileges — use only with test accounts.  

---

## 🧩 License

MIT License © 2025 — Educational and Web3 portfolio project.
