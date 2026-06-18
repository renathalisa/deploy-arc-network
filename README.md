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

2. Langkah-Langkah di Remix:
Buka Remix IDE.

Buat file baru bernama MyContract.sol di dalam folder contracts lalu tempel kode di atas.

Masuk ke tab Solidity Compiler (ikon nomor 3 dari atas) dan klik Compile MyContract.sol.

Masuk ke tab Deploy & Run Transactions (ikon nomor 4 dari atas).

Ubah dropdown Environment menjadi Injected Provider - MetaMask (Pastikan MetaMask Anda berada di jaringan Arc Testnet).

Isi pesan awal pada kolom di sebelah tombol Deploy (misalnya: "Hello Arc!"), lalu klik tombol Deploy dan setujui transaksi di MetaMask Anda. Selesai!

💻 PART 2: Deployment Menggunakan Foundry CLI
1. Kode Kontrak (Counter.sol)
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Counter {
    uint256 public number;

    function setNumber(uint256 newNumber) public {
        number = newNumber;
    }

    function increment() public {
        number++;
    }
}
2. Langkah Eksekusi di Terminal:
# Kloning proyek dari GitHub Anda
git clone [https://github.com/renathalisa/deploy-arc-network.git](https://github.com/renathalisa/deploy-arc-network.git)
cd deploy-arc-network

# Instal library bawaan yang diperlukan Foundry
forge install

# Buat file konfigurasi rahasia (.env)
echo 'ARC_TESTNET_RPC_URL="[https://rpc-testnet.arc.network](https://rpc-testnet.arc.network)"' >> .env
echo 'PRIVATE_KEY="MASUKKAN_PRIVATE_KEY_METAMASK_ANDA"' >> .env

# Aktifkan variabel di terminal
source .env

# Kompilasi smart contract
forge build

# Deploy kontrak ke jaringan Arc Testnet
forge create src/foundry/Counter.sol:Counter \
  --rpc-url $ARC_TESTNET_RPC_URL \
  --private-key $PRIVATE_KEY \
  --broadcast

3. Interaksi Kontrak (Menggunakan Cast):
Cek nilai angka saat ini di dalam blockchain:
cast call <ALAMAT_KONTRAK_HASIL_DEPLOY> "number()(uint256)" --rpc-url $ARC_TESTNET_RPC_URL

Panggil fungsi tambah angka (+1):
cast send <ALAMAT_KONTRAK_HASIL_DEPLOY> "increment()" --rpc-url $ARC_TESTNET_RPC_URL --private-key $PRIVATE_KEY

🇬🇧 English Version
This repository is a comprehensive step-by-step guide to deploying smart contracts on the Arc Network Testnet.

📓 PART 1: Remix IDE
Open Remix IDE.

Create MyContract.sol, paste the Solidity code provided above, and compile it.

Set the Environment dropdown to Injected Provider - MetaMask.

Enter an initial message and click Deploy, then confirm the transaction via MetaMask.

💻 PART 2: Foundry CLI
Clone this repository to your computer and run forge install.

Create a .env file containing your ARC_TESTNET_RPC_URL and PRIVATE_KEY.

Load the environment variables using source .env.

Compile the contract using forge build.

Deploy the contract using the forge create command provided above.

Interact with your contract using cast call or cast send commands.
EOF

