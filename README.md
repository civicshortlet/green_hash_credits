# Green Hash Credits (GHC)

**A Sustainable Bitcoin Mining Token on Stacks**

## Overview

Green Hash Credits (GHC) is a SIP-010 compliant fungible token on the Stacks blockchain that represents verified, renewable-energy-powered Bitcoin mining capacity. Each GHC token is backed by a verifiable amount of green hash power, enabling transparent trading and redemption of sustainable mining services.

## Features

- **SIP-010 Compliant**: Standard fungible token interface for compatibility with wallets and DeFi protocols.
- **Verified Miners**: Only miners verified for renewable energy sources (solar, wind, hydro, geothermal, nuclear) can issue credits.
- **Verifiers**: Trusted accounts can be added/removed as verifiers by the contract owner.
- **Credit Issuance**: Verifiers can issue mining credits to verified miners, increasing the circulating supply.
- **Credit Redemption**: Token holders can redeem credits, burning tokens and marking credits as redeemed.
- **Administrative Controls**: Contract owner can pause/unpause the contract and manage verifiers.
- **Transparency**: All key actions emit events for on-chain auditability.

## Token Details

- **Name**: Green Hash Credits
- **Symbol**: GHC
- **Decimals**: 6
- **Max Supply**: 1,000,000 GHC (with 6 decimals)

## File Structure

```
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

## Contract Functions

### SIP-010 Standard

- `transfer(amount, from, to, memo)` – Transfer GHC tokens.
- `get-name`, `get-symbol`, `get-decimals`, `get-balance`, `get-total-supply`, `get-token-uri`

### Administrative

- `add-verifier(verifier)` – Add a verifier (only owner).
- `remove-verifier(verifier)` – Remove a verifier (only owner).
- `pause-contract` / `unpause-contract` – Emergency pause/unpause (only owner).

### Miner Verification

- `verify-miner(miner, hash-power, energy-source)` – Verifier registers a miner.
- `update-miner-hash-power(miner, new-hash-power)` – Update hash power for a miner.

### Credit Issuance & Redemption

- `issue-credits(miner, credit-amount)` – Verifier issues credits to a miner.
- `redeem-credits(credit-id, amount)` – Token holder redeems credits.

### Read-Only

- `is-verified-miner(miner)`
- `get-miner-info(miner)`
- `is-verifier(account)`
- `is-contract-paused`
- `get-credit-info(credit-id)`
- `get-next-credit-id`
- `calculate-mining-reward(hash-power, duration)`

## Data Structures

- **verified-miners**: Maps miner principal to hash power, energy source, verification date, and status.
- **verifiers**: Maps principal to boolean (is verifier).
- **mining-credits**: Maps credit ID to miner, hash power, energy source, issue/redeem status, and dates.

## Events

- `contract-deployed`
- `miner-verified`
- `hash-power-updated`
- `credits-issued`
- `credits-redeemed`

## Getting Started

### Prerequisites

- [Clarinet](https://docs.hiro.so/clarinet/get-started) for local development and testing.
- Node.js (for test scripts).

### Deploying

1. Clone the repository.
2. Install dependencies:
   ```bash
   cd greenhash
   npm install
   ```
3. Run tests:
   ```bash
   npx clarinet test
   ```
4. Deploy to your desired Stacks network using Clarinet or your preferred deployment tool.

### Testing

- Tests are located in `greenhash/tests/green_hash.test.ts`.
- Use Clarinet or Vitest to run and extend tests.

## Security

- Only the contract owner can add/remove verifiers and pause/unpause the contract.
- Only verifiers can verify miners and issue credits.
- Only verified miners can receive credits.
- Only valid renewable energy sources are accepted.

## License

MIT License

---

**For more information, visit [greenbitcoin.org](https://greenbitcoin.org/).**
