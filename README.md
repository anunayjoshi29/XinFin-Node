## How to Setup XinFin Masternode

### Method 1:- Setup XinFin's XDC Masternode One-click Installer ###

To qualify for Masternode on XinFin Network, you need at least **10,000,000 XDC, for the long term.**


**Operating System**:

* Apple Mac
* Windows
* Linux - Ubuntu

**Step 1: Download [XinFin One-Click Installer](https://xinfin.org/setup-masternode) (to setup Masternode) for Windows, Linux, and Mac OS and Install on your local machine.**

**Step 2: Now Run the One Click Installer, Make sure you read the Terms properly then click on I Agree button.**

* **"C:\Program Files\XinFin-Network"** this will be your destination folder and this **"C:\Users\...\AppData\Roaming\XDCChain"** will contain your Keystore folder.
* Make sure, you create a backup of your Keystore folder.
* Now click on "XinFin Network" One click installer.
* You can see the address of One Click Installer in left side, Also you can change the Network.
* For changing the Network, click on "Develop" then select "Network" (XinFin - Main Network/ XinFin Apothem Network)
* You can check the Node status under the **[stats.xinfin.network](http://stats.xinfin.network/)**



https://user-images.githubusercontent.com/92325549/137081568-f1c99c1f-b035-4ef1-8576-04e327056064.mp4



**Step 3: Create a wallet for Masternode**

* Create your wallet address with Mnemonic Phrase or with Keystore. We always recommend to use Keystore for running a Masternode.
* Enter a strong password while creating the wallet.
* **Don't lose your Keystore file**
* **Don't share it with anyone**
* **Always take a backup of your Keystore file.**
* **If you lose it, all your funds will get locked.**
* After creating backup, Download your Keystore file.
* Now Access your wallet with Keystore and enter a valid password properly to access your wallet.
* If you are hosting a Masternode on Testnet then copy the Wallet address and paste it on **[XDC Faucet](https://faucet.apothem.network/)** for the Testnet XDC



https://user-images.githubusercontent.com/92325549/137081588-b644bef6-5b5c-43c6-a703-6459b82db483.mp4



**Step 4: Host your Masternode**

* For hosting the Masternode, you need to copy the private key and login the Masternode.
* For uploading the KYC, click on the "Become a Masternode"
* Check the KYC criteria, the KYC file should be in pdf format only.
* Once you upload your KYC, you need to enter the "Coinbase Address" which is in One Click Installer after that click on Apply button.
* Now you will be notify with sucessful toaster i.e **"You have successfully applied for Masternode"**
* You can check all the status regarding your Masternode here: **[master.apothem.network](https://master.apothem.network/)**.




https://user-images.githubusercontent.com/92325549/137086528-4a8c5c44-ce89-4a70-84f6-bc32aac8d681.mp4




---------------------------------

### Method 2 :- Setup XinFin Masternode Bootstrap Script ###

**For Mainnet**

Bootstrap Command XinFin Node Setup:-

```
sudo su -c "bash <(wget -qO- https://raw.githubusercontent.com/XinFinOrg/XinFin-Node/master/setup/bootstrap.sh)" root
```

Examples:-
```
$ sudo su -c "bash <(wget -qO- https://raw.githubusercontent.com/XinFinOrg/XinFin-Node/master/setup/bootstrap.sh)" root
[sudo] password for user:
Please enter your XinFin Network (mainnet/testnet/devnet) :- mainnet
Your running network is mainnet
Please enter your XinFin MasterNode Name :- Demo_Server
Your Masternode Name is Demo_Server

```


**For Testnet**
```
sudo su -c "bash <(wget -qO- https://raw.githubusercontent.com/XinFinOrg/XinFin-Node/master/setup/bootstrap.sh)" root
Please enter your XinFin Network (mainnet/testnet/devnet) :- testnet
Your running network is testnet
Please enter your XinFin MasterNode Name :- test01
Your Masternode Name is test01
```

**For Devnet**
```
sudo su -c "bash <(wget -qO- https://raw.githubusercontent.com/XinFinOrg/XinFin-Node/master/setup/bootstrap.sh)" root
Please enter your XinFin Network (mainnet/testnet/devnet) :- devnet
Your running network is devnet
Please enter your XinFin MasterNode Name :- test01
Your Masternode Name is test01
Generate new private key and wallet address.
If you have your own key, you can change after this and restart the node
Type 'Y' or 'y' to continue:
```

---------------------------------

### Method 3:- Setup XinFin Masternode Docker ###

**Operating System**: Ubuntu 20.04 64-bit or higher

Should be facing internet directly with **public IP** & **without NAT**

**Tools**: Docker, Docker Compose (v2.0+)

Setup (For Ubuntu 20.04 64-bit or higher Operating System)

**Clone repository**
```
git clone https://github.com/XinFinOrg/XinFin-Node.git
```

Enter `XinFin-Node` directory
```
cd XinFin-Node
```


**Step 1: Install Docker**
```
sudo ./setup/install_docker.sh
```

**Note:** With Docker Compose v2.0+, Docker Compose is included with Docker as a plugin. You only need to install Docker (Compose v2 comes bundled). The installation script will automatically check for:
- Ubuntu 20.04 or higher (64-bit only)
- Required system dependencies
- Existing Docker installations

**Step 2: Update .env file with details**
Create `.env` file by using the sample - `.env.example`

Enter either your company or product name in the INSTANCE_NAME field.

Enter your email address in CONTACT_DETAILS field.

```
cd mainnet # testnet
cp env.example .env
nano .env
```

**Step 3: Start your Node**

**For Mainnet**

You can start your node using either the convenience script or directly with Docker Compose:

**Option 1: Using the script (recommended)**
```
cd mainnet
sudo bash docker-up.sh
```

**Option 2: Using Docker Compose directly**
```
cd mainnet
sudo docker compose -f docker-compose.yml up -d
```

The script (`docker-up.sh`) automatically checks if Docker and Docker Compose v2 are installed before starting the node.

You should be able to see your node listed on the [XinFin Network](https://XinFin.network/) page.
Select Menu **"Switch to TestNet"** for **TestNetwork** and Select **"Switch to LiveNet"** to check **LiveNetwork** Stats.

Your coinbase address can be found in xdcchain/coinbase.txt file.

To stop the node:
```
cd mainnet
sudo bash docker-down.sh
```

Or using Docker Compose directly:
```
cd mainnet
sudo docker compose -f docker-compose.yml down
```

Attach XDC Console:
```
cd mainnet
sudo bash xdc-attach.sh
```


**For Testnet**

You can start your node using either the convenience script or directly with Docker Compose:

**Option 1: Using the convenience script (recommended)**
```
cd testnet
sudo bash docker-up.sh
```

**Option 2: Using Docker Compose directly**
```
cd testnet
sudo docker compose -f docker-compose.yml up -d
```

The convenience script (`docker-up.sh`) automatically checks if Docker and Docker Compose v2 are installed before starting the node.

You should be able to see your node listed on the [Apothem Network](https://apothem.network/#stats) page.
Select **"Switch to LiveNet"** to check **LiveNetwork** Stats and Select **"Switch to TestNet"** for **TestNetwork.**

Your coinbase address can be found in xdcchain/coinbase.txt file.

To stop the node:
```
cd testnet
sudo bash docker-down.sh
```

Or using Docker Compose directly:
```
cd testnet
sudo docker compose -f docker-compose.yml down
```

## Convenience Scripts

The repository includes several scripts to simplify node management:

### Docker Management Scripts

- **`docker-up.sh`** - Starts the node with Docker Compose. Automatically checks for Docker and Docker Compose v2 installation.
- **`docker-down.sh`** - Stops the node gracefully.
- **`docker-up-hash.sh`** - Starts the node with hash RPC configuration (if applicable).

All scripts use modern Docker Compose v2 syntax (`docker compose` instead of `docker-compose`).

### System Requirements

The installation and startup scripts automatically validate:
- **Operating System**: Ubuntu 20.04 or higher (64-bit only)
- **Architecture**: x86_64, aarch64, or arm64
- **Docker**: Docker Engine with Docker Compose v2 plugin

**Validate System Requirements**

You can validate your system requirements before installation by running:

```
bash setup/check_system.sh
```

This script checks:
- Ubuntu OS compatibility
- Ubuntu version (20.04 or higher)
- 64-bit architecture support

If any requirements are not met, the scripts will display clear error messages with instructions.

## How to setting RPC
By default, RPC is disabled. To enable RPC, follow these steps:

1. Copy `mainnet/env.example` to `mainnet/.env` (if not already created)
2. In the `.env` file, set:
   ```
   ENABLE_RPC=true
   ```

### Configure RPC Parameters

All RPC-related configurations are located in the `.env` file. You can modify the following parameters as needed:

**RPC API Configuration**

- `RPC_API`: List of RPC APIs (Default: db,eth,net,txpool,web3,XDPoS)
- `RPC_CORS_DOMAIN`: CORS domain settings (Default: \*)
- `RPC_ADDR`: RPC listening address (Default: 0.0.0.0)
- `RPC_PORT`: RPC port (Default: 8545)
- `RPC_VHOSTS`: Virtual host settings (Default: \*)

**WebSocket Configuration**

- `WS_API`: List of WebSocket APIs (Default: db,eth,net,txpool,web3,XDPoS)
- `WS_ADDR`: WebSocket listening address (Default: 0.0.0.0)
- `WS_ORIGINS`: Allowed WebSocket origins (Default: \*)
- `WS_PORT`: WebSocket port (Default: 8546)


## Troubleshooting


Public discussions on the technical issues, post articles and request for Enhancements and Technical Contributions.

- [Discord](https://discord.com/invite/KZdD6pkFxp)
- [Telegram](https://t.me/xinfintalk)
- [X (Twitter)](https://x.com/XDC_Network_)
- [Reddit](https://www.reddit.com/r/xinfin/)
- [GitHub](https://github.com/XinFinorg)
- [XinFin FAQs](https://xdc.org/resources/faqs)
