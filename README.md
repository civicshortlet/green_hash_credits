# Green Hash Credits (GHC)

<p align="center">
  <img src="https://greenbitcoin.org/logo.png" alt="Green Hash Credits Logo" width="120"/>
</p>

<p align="center">
  <b>A Sustainable Bitcoin Mining Token on Stacks</b><br/>
  <i>Empowering the transition to renewable energy in Bitcoin mining</i>
</p>

---

## Overview

Green Hash Credits (GHC) is a SIP-010 compliant fungible token on the Stacks blockchain that represents verified, renewable-energy-powered Bitcoin mining capacity. Each GHC token is backed by a verifiable amount of green hash power, enabling transparent trading and redemption of sustainable mining services.

---

## Features

- **SIP-010 Compliant**: Standard fungible token interface for compatibility with wallets and DeFi protocols.
- **Verified Miners**: Only miners verified for renewable energy sources (solar, wind, hydro, geothermal, nuclear) can issue credits.
- **Verifiers**: Trusted accounts can be added/removed as verifiers by the contract owner.
- **Credit Issuance**: Verifiers can issue mining credits to verified miners, increasing the circulating supply.
- **Credit Redemption**: Token holders can redeem credits, burning tokens and marking credits as redeemed.
- **Administrative Controls**: Contract owner can pause/unpause the contract and manage verifiers.
- **Transparency**: All key actions emit events for on-chain auditability.

---

## Token Details

| Name                | Symbol | Decimals | Max Supply         |
|---------------------|--------|----------|--------------------|
| Green Hash Credits  | GHC    | 6        | 1,000,000 GHC      |

---

## File Structure

```text
greenhash/
├── Clarinet.toml
├── package.json
├── tsconfig.json
├── vitest.config.js
├── contracts/
│   └── green_hash.clar         # Main Clarity smart contract
├── settings/
│   ├── Devnet.toml
│   ├── Mainnet.toml
│   └── Testnet.toml
└── tests/
    └── green_hash.test.ts      # Example test file
README.md
```

---

## Smart Contract Overview

The `green_hash.clar` contract implements:

- **SIP-010 Standard Functions**: Transfer, balance, supply, and metadata queries.
- **Administrative Functions**: Add/remove verifiers, pause/unpause contract.
- **Miner Verification**: Register and update verified miners using renewable energy.
- **Credit Issuance**: Mint credits for verified miners.
- **Credit Redemption**: Burn credits and mark as redeemed.
- **Read-Only Queries**: Check miner status, verifier status, contract state, and credit info.

---

## Key Data Structures

- **verified-miners**: Maps miner principal to hash power, energy source, verification date, and status.
- **verifiers**: Maps principal to boolean (is verifier).
- **mining-credits**: Maps credit ID to miner, hash power, energy source, issue/redeem status, and dates.

---

## Events

- `contract-deployed`
- `miner-verified`
- `hash-power-updated`
- `credits-issued`
- `credits-redeemed`

---

## Getting Started

### Prerequisites

- [Clarinet](https://docs.hiro.so/clarinet/get-started) for local development and testing.
- Node.js (for test scripts).

### Quick Start

```bash
# Clone the repository
$ git clone https://github.com/civicshortlet/green_hash_credits.git
$ cd green_hash_credits/greenhash

# Install dependencies
$ npm install

# Run tests
$ npx clarinet test
```

### Deployment

Deploy to your desired Stacks network using Clarinet or your preferred deployment tool. Update the `settings/` files for network configuration.

---

## Security & Governance

- Only the contract owner can add/remove verifiers and pause/unpause the contract.
- Only verifiers can verify miners and issue credits.
- Only verified miners can receive credits.
- Only valid renewable energy sources are accepted.

---

## License

This project is licensed under the MIT License.

---

<p align="center">
  <b>For more information, visit <a href="https://greenbitcoin.org/">greenbitcoin.org</a></b>
</p>
