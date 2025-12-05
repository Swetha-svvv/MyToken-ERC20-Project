# 🪙 MyToken (MTK) - ERC-20 Token

This project demonstrates a **basic ERC-20 token** implementation using **Solidity** and deployed on **Ethereum Remix IDE (JavaScript VM - London)**.  
It includes **token metadata, transfer functionality, allowance mechanism, and validation checks**, fulfilling all core ERC-20 requirements.

---

## 🚀 Project Overview
- Built using **Solidity 0.8.x**
- Fully compatible **ERC-20 Standard Token**
- Supports **transfer, approve, transferFrom**
- Includes **Transfer & Approval events**
- Validates zero-address transfers & balance/allowance limits
- Perfect for **beginners in Blockchain & Smart Contracts**

---

## 🔧 Technology Used
| Technology | Purpose |
|----------|---------|
| Solidity | Smart contract language |
| Remix IDE | Development & deployment |
| JavaScript VM (London) | Local blockchain environment |
| GitHub | Version control (optional) |

---

## 📄 Token Details
| Field | Value |
|-------|-------|
| **Name** | MyToken |
| **Symbol** | MTK |
| **Decimals** | 18 |
| **Total Supply** | 1,000,000 MTK |
| **Internal Supply Value** | `1000000000000000000000000` (1M × 10¹⁸) |

---

## 📁 Files in Repository
│── MyToken.sol # Smart contract
│── README.md # Project documentation
└── screenshots/ # Testing screenshots (recommended)

---

## ▶ How to Deploy Using Remix

1. Open **https://remix.ethereum.org/**
2. Create a new file: `MyToken.sol`
3. Paste the contract code
4. Go to **Solidity Compiler**
   - Version: **0.8.x**
   - Compile `MyToken.sol`
5. Go to **Deploy & Run**
   - Environment: **JavaScript VM (London)**
   - VALUE = 0
   - `_totalSupply` input: `1000000000000000000000000`
   - Click **Deploy**

You will see **MyToken at 0x...** under Deployed Contracts.

---

## 🧪 Testing Smart Contract Functions

### 1. Token Info Check
name() → "MyToken"
symbol() → "MTK"
decimals() → 18
totalSupply() → 1000000000000000000000000

shell
Copy code

### 2. Balance Check
balanceOf(deployer) → totalSupply

shell
Copy code

### 3. Transfer Test
transfer(receiver, 1000000000000000000) # 1 MTK

csharp
Copy code
✔ sender balance decreases  
✔ receiver balance increases  
✔ Transfer event emitted

### 4. Approve & Allowance Test
approve(spender, 3000000000000000000) # Approve 3 MTK
allowance(owner, spender) # Returns 3 MTK

shell
Copy code

### 5. transferFrom (Using Allowance)
transferFrom(owner, user2, 2000000000000000000) # 2 MTK

shell
Copy code
✔ balances update  
✔ allowance reduces correctly  

### 6. Validation / Error Case (Required for Report)
transfer(0x0000000000000000000000000000000000000000, 1000)

yaml
Copy code
❌ Reverts with `"Cannot transfer to zero address"`

---

## 📷 Required Screenshots for Submission

| Screenshot | Proof of |
|-----------|----------|
| Compilation success | Contract compiles clean |
| Deploy screen | Contract deployed |
| name, symbol, decimals, totalSupply | Metadata working |
| balanceOf(deployer) | Supply assigned |
| Successful transfer | Balance updates |
| approve + allowance | Allowance mechanism works |
| transferFrom success | spender transfer works |
| revert on zero address | Validation proof |

Place them inside:

/screenshots
