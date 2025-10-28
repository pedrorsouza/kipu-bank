// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

/// @title KipuBank — Um banco descentralizado simples em Solidity.
/// @author @pedrorsouza
/// @notice Permite depósitos e retiradas de ETH com controle de saldo individual.
/// @dev Código projetado para ser implantado via Remix IDE (Ethereum ou Testnet).

contract KipuBank {
    // ============================
    // 🔒 Variáveis Imutáveis / Constantes
    // ============================
    address public immutable owner;
    uint256 public constant MIN_DEPOSIT = 0.01 ether;

    // ============================
    // 💾 Variáveis de Armazenamento
    // ============================
    mapping(address => uint256) private balances;

    // ============================
    // 🔔 Eventos
    // ============================
    event Deposit(address indexed user, uint256 amount);
    event Withdraw(address indexed user, uint256 amount);

    // ============================
    // ⚠️ Erros personalizados
    // ============================
    error NotOwner();
    error InsufficientBalance();
    error ZeroAmount();
    error BelowMinimumDeposit();

    // ============================
    // 🏗️ Construtor
    // ============================
    constructor() {
        owner = msg.sender;
    }

    // ============================
    // 🛡️ Modifier
    // ============================
    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    // ============================
    // 💰 Função External Payable
    // ============================
    /// @notice Permite que qualquer usuário deposite ETH no contrato.
    function deposit() external payable {
        if (msg.value == 0) revert ZeroAmount();
        if (msg.value < MIN_DEPOSIT) revert BelowMinimumDeposit();

        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    // ============================
    // 🧮 Função Private
    // ============================
    /// @dev Função interna de retirada, chamada apenas pelo dono.
    function _withdraw(address _to, uint256 _amount) private {
        if (balances[_to] < _amount) revert InsufficientBalance();
        balances[_to] -= _amount;
        payable(_to).transfer(_amount);
        emit Withdraw(_to, _amount);
    }

    // ============================
    // 💸 Função External (Owner)
    // ============================
    /// @notice Permite ao dono do contrato sacar fundos de um usuário.
    function ownerWithdraw(address _user, uint256 _amount) external onlyOwner {
        _withdraw(_user, _amount);
    }

    // ============================
    // 👁️ Função External View
    // ============================
    /// @notice Consulta o saldo de um endereço.
    /// @param _user Endereço do usuário
    /// @return Saldo em wei
    function getBalance(address _user) external view returns (uint256) {
        return balances[_user];
    }

    // ============================
    // 🔄 Fallback
    // ============================
    receive() external payable {
    if (msg.value == 0) revert ZeroAmount();
    if (msg.value < MIN_DEPOSIT) revert BelowMinimumDeposit();

    balances[msg.sender] += msg.value;
    emit Deposit(msg.sender, msg.value);
    }
}
