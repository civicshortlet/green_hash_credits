;; title: Green Hash Credits - Sustainable Bitcoin Mining Token
;; version: 1.0.0
;; summary: Tokenized green Bitcoin mining credits representing verified renewable energy hash power
;; description: A fungible token that represents verified green Bitcoin mining capacity,
;;              allowing trading and redemption of sustainable mining services

;; traits
;; SIP-010 compliant fungible token

;; token definitions
(define-fungible-token green-hash-credits)

;; constants
(define-constant CONTRACT_OWNER tx-sender)
(define-constant ERR_UNAUTHORIZED (err u100))
(define-constant ERR_INSUFFICIENT_BALANCE (err u101))
(define-constant ERR_INVALID_AMOUNT (err u102))
(define-constant ERR_MINER_NOT_VERIFIED (err u103))
(define-constant ERR_ALREADY_VERIFIED (err u104))
(define-constant ERR_INVALID_HASH_POWER (err u105))
(define-constant ERR_CREDIT_NOT_FOUND (err u106))
(define-constant ERR_ALREADY_REDEEMED (err u107))
(define-constant TOKEN_NAME "Green Hash Credits")
(define-constant TOKEN_SYMBOL "GHC")
(define-constant TOKEN_DECIMALS u6)
(define-constant MAX_SUPPLY u1000000000000) ;; 1 million GHC with 6 decimals

;; data vars
(define-data-var total-supply uint u0)
(define-data-var contract-paused bool false)

;; data maps
(define-map verified-miners
    principal
    {
        hash-power: uint,
        renewable-energy-source: (string-ascii 100),
        verification-date: uint,
        verified: bool,
    }
)

(define-map verifiers
    principal
    bool
)

(define-map mining-credits
    uint
    {
        miner: principal,
        hash-power: uint,
        energy-source: (string-ascii 100),
        issued-date: uint,
        redeemed: bool,
        redeemed-by: (optional principal),
        redemption-date: (optional uint),
    }
)

(define-data-var next-credit-id uint u1)
