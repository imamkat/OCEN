;; OceanCoin - Deep Sea Exploration Token Contract
;; With Tidal Wave Tracking System

(define-fungible-token oceancoin)

;; Constants and Error Codes
(define-constant NEPTUNE-CAPTAIN tx-sender)
(define-constant ERR-CAPTAIN-ONLY (err u100))
(define-constant ERR-OXYGEN-DEPLETED (err u101))
(define-constant ERR-DIVE-COOLDOWN (err u102))

;; Token Configuration
(define-data-var token-name (string-utf8 32) u"OceanCoin")
(define-data-var token-symbol (string-utf8 5) u"OCEN")
(define-data-var total-supply uint u0)
(define-data-var max-supply uint u42000000000)

;; Deep Dive Cooldown Tracking
(define-map dive-last-wave 
  principal 
  {last-dive-wave: uint}
)

;; Define the submarine-vault map
(define-map submarine-vault 
  principal 
  {
    treasure-amount: uint,
    submerge-wave: uint,
    surface-wave: uint
  }
)

;; Tidal Wave Tracking
(define-data-var current-tidal-wave uint u0)

;; Update Tidal Wave Function
(define-public (advance-tidal-wave)
  (begin
    ;; Increment tidal wave
    (var-set current-tidal-wave 
      (+ (var-get current-tidal-wave) u1)
    )
    (ok (var-get current-tidal-wave))
  )
)

;; Read Current Tidal Wave
(define-read-only (get-tidal-wave)
  (var-get current-tidal-wave)
)

;; Deep Sea Transfer with Dive Cooldown Check
(define-public (deep-sea-transfer 
  (amount uint) 
  (destination principal)
)
  (let 
    (
      ;; Retrieve last dive wave for sender
      (last-dive-info 
        (default-to 
          {last-dive-wave: u0} 
          (map-get? dive-last-wave tx-sender)
        )
      )

      ;; Current tidal wave
      (current-wave (var-get current-tidal-wave))
    )
    ;; Check dive cooldown (10 wave minimum between transfers)
    (asserts! 
      (>= current-wave (+ (get last-dive-wave last-dive-info) u10)) 
      ERR-DIVE-COOLDOWN
    )

    ;; Perform token transfer
    (try! (ft-transfer? oceancoin amount tx-sender destination))

    ;; Update last dive wave for sender
    (map-set dive-last-wave 
      tx-sender 
      {last-dive-wave: current-wave}
    )

    (ok true)
  )
)

;; Submarine Vault Mechanism with Tidal Wave
(define-public (store-in-submarine 
  (treasure-amount uint) 
  (submerge-duration uint)
)
  (let 
    (
      ;; Current tidal wave
      (current-wave (var-get current-tidal-wave))

      ;; Calculate surface wave
      (surface-wave (+ current-wave submerge-duration))
    )
    ;; Transfer tokens to submarine
    (try! (deep-sea-transfer treasure-amount (as-contract tx-sender)))

    ;; Store submarine information with explicit wave
    (map-set submarine-vault tx-sender {
      treasure-amount: treasure-amount,
      submerge-wave: current-wave,
      surface-wave: surface-wave
    })

    (ok true)
  )
)

;; Vote on Expedition with Tidal Wave Check
(define-public (join-sea-expedition 
  (expedition-id uint)
)
  (let 
    (
      ;; Current tidal wave
      (current-wave (var-get current-tidal-wave))

      ;; Retrieve expedition information
      (expedition 
        (unwrap! 
          (map-get? naval-expeditions {expedition-id: expedition-id}) 
          (err u113)
        )
      )
    )
    ;; Check if expedition is still accepting crew based on wave
    (asserts! 
      (< current-wave (get sail-wave expedition)) 
      (err u114)
    )

    ;; Additional expedition joining logic here
    (ok true)
  )
)

;; Surface from Submarine with Tidal Wave Check
(define-public (surface-from-submarine)
  (let 
    (
      ;; Current tidal wave
      (current-wave (var-get current-tidal-wave))

      ;; Retrieve submarine information
      (submarine-info 
        (unwrap! 
          (map-get? submarine-vault tx-sender) 
          (err u111)
        )
      )
    )
    ;; Check if surface wave has been reached
    (asserts! 
      (>= current-wave (get surface-wave submarine-info)) 
      (err u112)
    )

    ;; Transfer stored tokens back
    (try! 
      (as-contract 
        (ft-transfer? 
          oceancoin 
          (get treasure-amount submarine-info)
          (as-contract tx-sender) 
          tx-sender
        )
      )
    )

    ;; Remove submarine record
    (map-delete submarine-vault tx-sender)

    (ok true)
  )
)

(define-data-var next-expedition-id uint u0)

(define-map naval-expeditions 
  {expedition-id: uint} 
  {
    fleet-admiral: principal,
    expedition-log: (string-utf8 200),
    crew-for: uint,
    crew-against: uint,
    is-active: bool,
    planning-wave: uint,
    sail-wave: uint
  }
)

;; Naval Expedition Proposal with Tidal Wave
(define-public (propose-naval-expedition 
  (expedition-log (string-utf8 200))
  (preparation-period uint)
)
  (let 
    (
      ;; Current tidal wave
      (current-wave (var-get current-tidal-wave))

      ;; Calculate sail wave
      (sail-wave (+ current-wave preparation-period))

      ;; Generate expedition ID
      (expedition-id (var-get next-expedition-id))
    )
    ;; Create expedition with explicit wave tracking
    (map-set naval-expeditions 
      {expedition-id: expedition-id}
      {
        fleet-admiral: tx-sender,
        expedition-log: expedition-log,
        crew-for: u0,
        crew-against: u0,
        is-active: true,
        planning-wave: current-wave,
        sail-wave: sail-wave
      }
    )

    ;; Increment expedition ID
    (var-set next-expedition-id (+ expedition-id u1))

    (ok expedition-id)
  )
)