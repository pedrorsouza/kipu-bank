# 🏦 KipuBank

Um contrato inteligente simples de **banco descentralizado**, desenvolvido em **Solidity**, que permite aos usuários **depositar** e ao **dono** do contrato realizar **saques controlados**.

---

## 🚀 Funcionalidades

- **Depósito (payable)**: Qualquer conta pode enviar ETH e aumentar seu saldo.
- **Consulta de saldo (view)**: Qualquer um pode consultar seu próprio saldo.
- **Saque (somente dono)**: O dono do contrato pode transferir fundos de contas específicas.
- **Erros personalizados**: Reduzem o custo de gas e tornam o código mais seguro.
- **Eventos**: Registram todas as transações para auditoria e transparência.

---

## 🧠 Estrutura

| Tipo | Exemplo no contrato |
|------|----------------------|
| Variável `immutable` | `owner` |
| Variável `constant` | `MIN_DEPOSIT` |
| Variável de armazenamento | `balances` |
| Mapping | `mapping(address => uint256)` |
| Eventos | `Deposit`, `Withdraw` |
| Erros personalizados | `NotOwner`, `ZeroAmount`, `InsufficientBalance`, `BelowMinimumDeposit` |
| Construtor | Define o dono (owner) |
| Modifier | `onlyOwner()` |
| Função external payable | `deposit()` |
| Função private | `_withdraw()` |
| Função external view | `getBalance()` |

---

## ⚙️ Como testar no Remix

### 1. Acesse o Remix IDE
👉 [https://remix.ethereum.org](https://remix.ethereum.org)

### 2. Crie o arquivo
- No painel esquerdo, clique em **File Explorer**.
- Crie uma nova pasta `/contracts`.
- Dentro dela, crie o arquivo **`KipuBank.sol`**.
- Cole o código acima.

### 3. Compile
- Vá até a aba **Solidity Compiler** (ícone do diamante).
- Selecione a versão **0.8.26**.
- Clique em **Compile KipuBank.sol**.

### 4. Implantar (Deploy)
- Vá até **Deploy & Run Transactions** (ícone do Ethereum).
- Em “Environment”, selecione:
  - `Remix VM (para testes locais)` ou  
  - `Injected Provider (Metamask)` para uma **testnet real** (ex: Sepolia).
- Clique em **Deploy**.
- Aprove a transação no Metamask, se for o caso.

### 5. Interagir
Após o deploy:
- Use o botão **deposit** (enviando algum valor em ETH).
- Chame **getBalance(address)** para verificar o saldo.
- (Somente o dono) pode usar **ownerWithdraw(address, amount)**.

---

## 🧱 Endereço do Contrato Implantado

- **Testnet:** Sepolia  
- **Endereço:** `0x05382c51d1da2e335331ac3950f4bc1c71fe6b83`  
- **Verificação:** [Etherscan Sepolia](https://sepolia.etherscan.io/address/0x05382c51d1da2e335331ac3950f4bc1c71fe6b83)

---

## 🔐 Notas de Segurança

- Nunca envie valores reais (mainnet) durante testes.  
- Certifique-se de usar **testnets** como Goerli ou Sepolia.  
- O dono tem poder de saque — portanto, use apenas com contas de teste.  

---

## 🧩 Licença

MIT License © 2025 — Projeto educacional e de portfólio Web3.
