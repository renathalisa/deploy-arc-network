cat << 'EOF' > README.md
# 🏗️ Arc Network Deployment Tutorials

## 🇮🇩 Bahasa Indonesia

Repository ini adalah panduan lengkap langkah demi langkah untuk melakukan deployment smart contract di jaringan **Arc Network Testnet**. Tutorial ini mencakup metode deployment menggunakan **Remix IDE** (Part 1) dan **Foundry CLI** (Part 2).

### 🛠️ Persiapan Awal
1. **Metamask Wallet**: Tambahkan jaringan Arc Testnet ke wallet Anda.
2. **Ambil Faucet**: Kunjungi [Arc Network Faucet](https://faucet.arc.network) untuk meminta token uji coba gratis.
3. **Private Key**: Ekstrak Private Key dari Metamask Anda (jangan pernah membagikan ini ke orang lain!).

---

### 📓 PART 1: Deployment Menggunakan Remix IDE

#### 1. Kode Kontrak (`MyContract.sol`)
```solidity
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract MyContract {
    string public message;

    constructor(string memory _initialMessage) {
        message = _initialMessage;
    }

    function updateMessage(string memory _newMessage) public {
        message = _newMessage;
    }
}
