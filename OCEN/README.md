# 🌊 OceanCoin (OCEN) - Deep Sea Exploration Token Contract

> *"Dive into the depths of decentralized finance, where every transaction explores uncharted waters and treasures await in the ocean's embrace."*

## 🔱 Overview

OceanCoin is an innovative fungible token built for the Stacks blockchain using Clarity. Inspired by deep sea exploration and naval adventures, it transforms traditional DeFi mechanics into an immersive oceanic experience where users become marine explorers discovering the treasures of the digital sea.

## 🌊 Core Features

### Tidal Wave System
- **Natural Rhythms**: The ocean follows tidal wave cycles, governing all major contract interactions
- **Predictable Timing**: Tidal waves provide a natural clock for the ecosystem
- **Marine Immersion**: Every function flows with oceanic timing and terminology

### Submarine Vault (Deep Storage)
- **Pressure-Sealed Security**: Submerge your OCEN tokens deep beneath the waves
- **Automatic Surfacing**: Tokens automatically surface after the specified duration
- **No Decompression Issues**: Retrieve your full treasure without penalties
- **Flexible Depth**: Choose how long to keep your tokens in deep storage

### Naval Expedition System (Governance)
- **Fleet Coordination**: Admirals can propose new oceanic expeditions
- **Crew Voting**: Marine explorers vote to support or oppose expeditions
- **Preparation Tides**: Built-in time for expedition planning before setting sail
- **Active Monitoring**: Track expedition status and crew participation

### Deep Dive Cooldown Protection
- **Current Safety**: 10 Tidal Wave cooldown between deep sea transfers
- **Anti-Turbulence**: Prevents rapid transaction storms that could destabilize the waters
- **Nautical Security**: Ocean-themed mechanics that enhance both immersion and safety

## 🏝️ Token Economics

- **Name**: OceanCoin
- **Symbol**: OCEN
- **Max Supply**: 42,000,000,000 OCEN
- **Initial Supply**: 0 (requires separate treasure generation implementation)
- **Decimals**: Standard Stacks fungible token precision
- **Theme**: Deep sea exploration and marine treasures

## ⚓ Contract Functions

### Navigation Functions

#### `advance-tidal-wave()`
- **Purpose**: Progress the ocean through tidal cycles
- **Access**: Public (any mariner can call)
- **Returns**: New tidal wave number
- **Usage**: Essential for all time-based ocean mechanics

#### `get-tidal-wave()`
- **Purpose**: Check current tidal wave cycle
- **Type**: Read-only function
- **Returns**: Current tidal wave as uint
- **Cost**: Minimal (surface-level reading)

### Deep Sea Transfer Functions

#### `deep-sea-transfer(amount, destination)`
- **Purpose**: Transfer OCEN tokens through deep ocean currents
- **Cooldown**: 10 Tidal Waves between transfers per explorer
- **Parameters**:
  - `amount`: Treasure amount to transfer across the depths
  - `destination`: Recipient explorer's principal address
- **Protection**: Prevents transaction storms through dive cooldown

### Submarine Functions

#### `store-in-submarine(treasure-amount, submerge-duration)`
- **Purpose**: Submerge OCEN tokens in deep-sea submarine storage
- **Parameters**:
  - `treasure-amount`: Amount of OCEN to store underwater
  - `submerge-duration`: Number of Tidal Waves to remain submerged
- **Mechanism**: Calculates automatic surfacing wave
- **Storage**: Creates submarine vault record with depth timing

#### `surface-from-submarine()`
- **Purpose**: Bring tokens back to the surface from submarine storage
- **Conditions**: Can only surface after the designated tidal wave
- **Security**: Automatic validation of surfacing timing
- **Cleanup**: Removes submarine record after successful retrieval

### Expedition Functions

#### `propose-naval-expedition(expedition-log, preparation-period)`
- **Purpose**: Create new expedition proposals for crew voting
- **Parameters**:
  - `expedition-log`: Up to 200 characters describing the naval mission
  - `preparation-period`: Tidal Waves until expedition departure
- **Returns**: Unique expedition ID for crew tracking
- **Access**: Open to all qualified fleet admirals

#### `join-sea-expedition(expedition-id)`
- **Purpose**: Join an active expedition before it sets sail
- **Parameter**: `expedition-id` - ID of the expedition to join
- **Validation**: Ensures expedition is still accepting crew members
- **Timing**: Must join before the sail wave arrives

## 🚨 Error Codes

- **ERR-CAPTAIN-ONLY (100)**: Function restricted to Neptune Captain
- **ERR-OXYGEN-DEPLETED (101)**: Insufficient oxygen for deep operation
- **ERR-DIVE-COOLDOWN (102)**: Transfer attempted too soon after last dive
- **ERR-EXPEDITION-NOT-FOUND (113)**: Invalid expedition ID provided
- **ERR-EXPEDITION-SAILED (114)**: Attempted to join after expedition departed
- **ERR-NO-SUBMARINE (111)**: No submarine record found for explorer
- **ERR-STILL-SUBMERGED (112)**: Surface wave not yet reached

## 🚢 Deployment Guide

### Prerequisites
```bash
# Install Clarinet for ocean navigation
npm install -g @hirosystems/clarinet-cli

# Verify your navigation tools
clarinet --version
```

### Local Ocean Testing
```bash
# Chart your course
clarinet new oceancoin-project
cd oceancoin-project

# Deploy to local waters
cp oceancoin.clar contracts/

# Test the waters
clarinet check

# Full ocean simulation
clarinet test
```

### Deep Water Deployment
```bash
# Navigate to testnet waters
clarinet deploy --testnet

# Set sail for mainnet (after thorough sea trials)
clarinet deploy --mainnet
```

## 🧭 Usage Examples

### Basic Ocean Operations
```clarity
;; Create a new tidal wave
(contract-call? .oceancoin advance-tidal-wave)

;; Check ocean conditions
(contract-call? .oceancoin get-tidal-wave)

;; Transfer treasure through deep currents (1000 OCEN with dive protection)
(contract-call? .oceancoin deep-sea-transfer u1000 'SP2J6ZY48GV1EZ5V2V5RB9MP66SW86PYKKNRV9EJ7)
```

### Submarine Operations
```clarity
;; Submerge 5000 OCEN for 100 tidal waves
(contract-call? .oceancoin store-in-submarine u5000 u100)

;; Surface treasure from submarine storage
(contract-call? .oceancoin surface-from-submarine)
```

### Naval Expeditions
```clarity
;; Propose a deep sea expedition
(contract-call? .oceancoin propose-naval-expedition "Explore the Mariana Trench for rare minerals" u75)

;; Join an active expedition
(contract-call? .oceancoin join-sea-expedition u0)
```

## 🐠 Marine Ecosystem Integration

### For Ocean-Themed dApps
- **Expedition Rewards**: Use naval system for distributing marine treasures
- **Depth Progression**: Link tidal waves to diving experience levels
- **Underwater Economics**: Submarine storage for guild treasuries
- **Crew Coordination**: Expedition voting creates maritime communities

### For DeFi Protocols
- **Liquidity Pools**: Submarine system provides deep liquidity staking
- **Ocean Governance**: Expedition system enables maritime DAO governance
- **Current Protection**: Built-in cooldowns prevent flash loan attacks
- **Tidal Mechanics**: Wave system for time-dependent yield farming

## 🌊 Advanced Ocean Features

### Tidal-Based Mechanics
- All major functions flow with tidal wave progression
- Natural cooldowns and storage periods using oceanic timing
- Creates organic economic cycles like real ocean tides

### Fleet Governance
- Decentralized expedition proposals from experienced admirals
- Democratic crew voting on naval missions
- Transparent preparation and sailing phases

### Security Through Nature
- Dive cooldowns prevent transaction whirlpools
- Submarine locks encourage long-term treasure holding
- Error handling maintains ocean ecosystem stability

## 🔧 Customization Options

### Adding Treasure Generation
```clarity
;; Example treasure minting function (add to contract)
(define-public (discover-treasure (amount uint) (explorer principal))
  (begin
    (asserts! (is-eq tx-sender NEPTUNE-CAPTAIN) ERR-CAPTAIN-ONLY)
    (ft-mint? oceancoin amount explorer)
  )
)
```

### Enhanced Expedition System
```clarity
;; Add expedition rewards, marine requirements, or complex crew dynamics
;; Extend expedition data for richer oceanic gameplay
```

## 🏖️ Marine Community Features

### Depth Levels
- **Surface Operations**: Basic transfers and standard functions
- **Shallow Waters**: Short-term submarine storage (1-10 waves)
- **Deep Ocean**: Long-term submarine storage (50+ waves)
- **Abyssal Zone**: Ultra-long-term storage with enhanced rewards potential

### Fleet Coordination
- **Solo Explorers**: Individual treasure management and transfers
- **Expedition Crews**: Collaborative ocean missions through voting
- **Fleet Admirals**: Leadership roles in major naval operations
- **Neptune's Council**: Advanced governance for protocol decisions

## 🌟 Community & Support

### Best Practices
- Monitor tidal wave cycles for optimal transaction timing
- Use submarine storage for long-term treasure accumulation
- Participate in expedition voting to shape ocean community
- Test all deep-sea operations on testnet first

### Integration Guidelines
- Compatible with all major Stacks wallet providers
- Integrates seamlessly with ocean-themed DEX protocols
- Supports cross-chain bridge operations for multi-ocean exploration
