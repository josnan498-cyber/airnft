;; Air Monitoring Registry Contract
;; Manages air quality monitoring stations and their certification status
;; Provides verification and data validation for air quality measurements

;; Error codes
(define-constant ERR-NOT-AUTHORIZED (err u200))
(define-constant ERR-STATION-NOT-FOUND (err u201))
(define-constant ERR-STATION-EXISTS (err u202))
(define-constant ERR-INVALID-PARAMS (err u203))
(define-constant ERR-STATION-NOT-CERTIFIED (err u204))
(define-constant ERR-CALIBRATION-OVERDUE (err u205))
(define-constant ERR-MAINTENANCE-REQUIRED (err u206))
(define-constant ERR-INVALID-LOCATION (err u207))
(define-constant ERR-OPERATOR-NOT-VERIFIED (err u208))
(define-constant ERR-MEASUREMENT-REJECTED (err u209))
(define-constant ERR-DEVICE-MALFUNCTION (err u210))

;; Contract owner (regulatory authority)
(define-data-var contract-owner principal tx-sender)

;; Next station ID
(define-data-var next-station-id uint u1)

;; Total number of registered stations
(define-data-var total-stations uint u0)

;; Total number of certified stations
(define-data-var total-certified-stations uint u0)

;; Certification fee (in microSTX)
(define-data-var certification-fee uint u1000000) ;; 1 STX

;; Calibration requirement period (blocks, ~3 months)
(define-data-var calibration-period uint u12960)

;; Maintenance requirement period (blocks, ~1 month)
(define-data-var maintenance-period uint u4320)

;; Station status constants
(define-constant STATUS-PENDING u1)
(define-constant STATUS-CERTIFIED u2)
(define-constant STATUS-SUSPENDED u3)
(define-constant STATUS-REVOKED u4)
(define-constant STATUS-MAINTENANCE u5)

;; Device type constants
(define-constant DEVICE-TYPE-GOVERNMENT u1)
(define-constant DEVICE-TYPE-RESEARCH u2)
(define-constant DEVICE-TYPE-COMMERCIAL u3)
(define-constant DEVICE-TYPE-COMMUNITY u4)

;; Main monitoring station registry
(define-map monitoring-stations
  uint
  {
    name: (string-ascii 50),
    operator: principal,
    location: (string-ascii 100),
    latitude: int,           ;; * 1000000 for precision
    longitude: int,          ;; * 1000000 for precision
    elevation: uint,         ;; meters above sea level
    device-type: uint,       ;; Government, Research, Commercial, Community
    device-model: (string-ascii 30),
    device-serial: (string-ascii 20),
    installation-date: uint,
    status: uint,            ;; Pending, Certified, Suspended, Revoked, Maintenance
    certification-date: uint,
    certification-expires: uint,
    operator-license: (string-ascii 30)
  }
)

;; Station operational data
(define-map station-operations
  uint
  {
    total-measurements: uint,
    last-measurement: uint,      ;; Block height of last measurement
    last-calibration: uint,      ;; Block height of last calibration
    next-calibration-due: uint,  ;; Block height when calibration is due
    last-maintenance: uint,      ;; Block height of last maintenance
    next-maintenance-due: uint,  ;; Block height when maintenance is due
    uptime-percentage: uint,     ;; Percentage * 100
    error-count: uint,           ;; Number of measurement errors
    reliability-score: uint      ;; Score 0-10000 (0-100.00%)
  }
)

;; Station technical specifications
(define-map station-specifications
  uint
  {
    pm25-range-min: uint,     ;; Minimum detectable PM2.5 in ug/m3
    pm25-range-max: uint,     ;; Maximum detectable PM2.5 in ug/m3
    pm10-range-min: uint,     ;; Minimum detectable PM10 in ug/m3
    pm10-range-max: uint,     ;; Maximum detectable PM10 in ug/m3
    co2-range-min: uint,      ;; Minimum detectable CO2 in ppm
    co2-range-max: uint,      ;; Maximum detectable CO2 in ppm
    temperature-range-min: int, ;; Minimum operating temperature * 100
    temperature-range-max: int, ;; Maximum operating temperature * 100
    humidity-range-min: uint,   ;; Minimum operating humidity * 100
    humidity-range-max: uint,   ;; Maximum operating humidity * 100
    measurement-frequency: uint, ;; Measurements per hour
    accuracy-rating: uint       ;; Accuracy percentage * 100
  }
)

;; Certified operators registry
(define-map certified-operators
  principal
  {
    operator-name: (string-ascii 50),
    license-number: (string-ascii 30),
    certification-date: uint,
    certification-expires: uint,
    stations-operated: uint,
    violations: uint,
    active: bool
  }
)

;; Station quality assurance data
(define-map quality-assurance
  uint
  {
    data-completeness: uint,     ;; Percentage * 100
    measurement-accuracy: uint,   ;; Percentage * 100
    calibration-drift: uint,     ;; Percentage * 100
    maintenance-compliance: bool,
    audit-score: uint,           ;; Score 0-100
    last-audit-date: uint,
    next-audit-due: uint,
    quality-flags: uint          ;; Bitmask for various quality issues
  }
)

;; Environmental conditions at station location
(define-map environmental-conditions
  uint
  {
    typical-wind-speed: uint,    ;; m/s * 100
    predominant-wind-direction: uint, ;; Degrees (0-360)
    seasonal-temperature-min: int,    ;; Celsius * 100
    seasonal-temperature-max: int,    ;; Celsius * 100
    annual-precipitation: uint,       ;; mm per year
    pollution-sources-nearby: bool,
    urban-density: uint,             ;; 1=Rural, 2=Suburban, 3=Urban, 4=Dense Urban
    terrain-type: uint               ;; 1=Flat, 2=Hilly, 3=Mountainous, 4=Coastal
  }
)

;; Station maintenance records
(define-map maintenance-records
  {station-id: uint, maintenance-id: uint}
  {
    maintenance-date: uint,
    maintenance-type: uint,      ;; 1=Routine, 2=Calibration, 3=Repair, 4=Upgrade
    technician: principal,
    description: (string-ascii 100),
    parts-replaced: (string-ascii 50),
    cost: uint,
    downtime-hours: uint,
    verification-passed: bool
  }
)

;; Read-only functions

;; Get station details
(define-read-only (get-station-details (station-id uint))
  (map-get? monitoring-stations station-id)
)

;; Get station operational data
(define-read-only (get-station-operations (station-id uint))
  (map-get? station-operations station-id)
)

;; Get station specifications
(define-read-only (get-station-specifications (station-id uint))
  (map-get? station-specifications station-id)
)

;; Get operator information
(define-read-only (get-operator-info (operator principal))
  (map-get? certified-operators operator)
)

;; Get quality assurance data
(define-read-only (get-quality-assurance (station-id uint))
  (map-get? quality-assurance station-id)
)

;; Get environmental conditions
(define-read-only (get-environmental-conditions (station-id uint))
  (map-get? environmental-conditions station-id)
)

;; Get maintenance record
(define-read-only (get-maintenance-record (station-id uint) (maintenance-id uint))
  (map-get? maintenance-records {station-id: station-id, maintenance-id: maintenance-id})
)

;; Check if station is certified
(define-read-only (is-station-certified (station-id uint))
  (let (
    (station (map-get? monitoring-stations station-id))
  )
    (match station
      station-data (is-eq (get status station-data) STATUS-CERTIFIED)
      false
    )
  )
)

;; Check if calibration is due
(define-read-only (is-calibration-due (station-id uint))
  (let (
    (operations (map-get? station-operations station-id))
  )
    (match operations
      ops-data (<= (get next-calibration-due ops-data) stacks-block-height)
      false
    )
  )
)

;; Check if maintenance is due
(define-read-only (is-maintenance-due (station-id uint))
  (let (
    (operations (map-get? station-operations station-id))
  )
    (match operations
      ops-data (<= (get next-maintenance-due ops-data) stacks-block-height)
      false
    )
  )
)

;; Get platform statistics
(define-read-only (get-platform-stats)
  {
    total-stations: (var-get total-stations),
    certified-stations: (var-get total-certified-stations),
    next-station-id: (var-get next-station-id),
    certification-fee: (var-get certification-fee)
  }
)

;; Calculate station reliability score
(define-read-only (calculate-reliability-score (station-id uint))
  (let (
    (operations (unwrap! (map-get? station-operations station-id) (err ERR-STATION-NOT-FOUND)))
    (qa (unwrap! (map-get? quality-assurance station-id) (err ERR-STATION-NOT-FOUND)))
    (uptime (get uptime-percentage operations))
    (accuracy (get measurement-accuracy qa))
    (completeness (get data-completeness qa))
    (audit-score (* (get audit-score qa) u100)) ;; Convert to basis points
  )
    ;; Weighted average: 30% uptime, 25% accuracy, 25% completeness, 20% audit
    (ok (/ (+ (* uptime u30) (* accuracy u25) (* completeness u25) (* audit-score u20)) u100))
  )
)

;; Get contract owner
(define-read-only (get-contract-owner)
  (var-get contract-owner)
)

;; Private functions

;; Validate location coordinates
(define-private (validate-coordinates (latitude int) (longitude int))
  (and
    (>= latitude -90000000)   ;; -90 degrees
    (<= latitude 90000000)    ;; 90 degrees
    (>= longitude -180000000) ;; -180 degrees
    (<= longitude 180000000)  ;; 180 degrees
  )
)

;; Update station status and counters
(define-private (update-station-status (station-id uint) (old-status uint) (new-status uint))
  (begin
    ;; Update certified stations counter
    (if (and (is-eq old-status STATUS-CERTIFIED) (not (is-eq new-status STATUS-CERTIFIED)))
      (var-set total-certified-stations (- (var-get total-certified-stations) u1))
      (if (and (not (is-eq old-status STATUS-CERTIFIED)) (is-eq new-status STATUS-CERTIFIED))
        (var-set total-certified-stations (+ (var-get total-certified-stations) u1))
        true
      )
    )
    (ok true)
  )
)

;; Public functions

;; Register a new monitoring station
(define-public (register-monitoring-station
  (name (string-ascii 50))
  (location (string-ascii 100))
  (latitude int)
  (longitude int)
  (elevation uint)
  (device-type uint)
  (device-model (string-ascii 30))
  (device-serial (string-ascii 20))
  (operator-license (string-ascii 30))
)
  (let (
    (station-id (var-get next-station-id))
    (current-block stacks-block-height)
  )
    ;; Validate input parameters
    (asserts! (validate-coordinates latitude longitude) ERR-INVALID-LOCATION)
    (asserts! (and (>= device-type DEVICE-TYPE-GOVERNMENT) (<= device-type DEVICE-TYPE-COMMUNITY)) ERR-INVALID-PARAMS)
    (asserts! (> elevation u0) ERR-INVALID-PARAMS)
    
    ;; Check if operator is certified (for non-government stations)
    (if (not (is-eq device-type DEVICE-TYPE-GOVERNMENT))
      (asserts! (is-some (map-get? certified-operators tx-sender)) ERR-OPERATOR-NOT-VERIFIED)
      true
    )
    
    ;; Register station
    (map-set monitoring-stations station-id {
      name: name,
      operator: tx-sender,
      location: location,
      latitude: latitude,
      longitude: longitude,
      elevation: elevation,
      device-type: device-type,
      device-model: device-model,
      device-serial: device-serial,
      installation-date: current-block,
      status: STATUS-PENDING,
      certification-date: u0,
      certification-expires: u0,
      operator-license: operator-license
    })
    
    ;; Initialize operational data
    (map-set station-operations station-id {
      total-measurements: u0,
      last-measurement: current-block,
      last-calibration: current-block,
      next-calibration-due: (+ current-block (var-get calibration-period)),
      last-maintenance: current-block,
      next-maintenance-due: (+ current-block (var-get maintenance-period)),
      uptime-percentage: u10000, ;; Start at 100%
      error-count: u0,
      reliability-score: u8000   ;; Start at 80%
    })
    
    ;; Initialize quality assurance
    (map-set quality-assurance station-id {
      data-completeness: u10000,  ;; 100%
      measurement-accuracy: u9500, ;; 95%
      calibration-drift: u0,
      maintenance-compliance: true,
      audit-score: u85, ;; 85/100
      last-audit-date: current-block,
      next-audit-due: (+ current-block u17280), ;; ~4 months
      quality-flags: u0
    })
    
    ;; Update counters
    (var-set next-station-id (+ station-id u1))
    (var-set total-stations (+ (var-get total-stations) u1))
    
    (ok station-id)
  )
)

;; Certify a monitoring station (only contract owner)
(define-public (certify-station (station-id uint) (certification-period uint))
  (let (
    (station (unwrap! (map-get? monitoring-stations station-id) ERR-STATION-NOT-FOUND))
    (current-block stacks-block-height)
    (certification-expires (+ current-block certification-period))
    (old-status (get status station))
  )
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR-NOT-AUTHORIZED)
    (asserts! (is-eq old-status STATUS-PENDING) ERR-INVALID-PARAMS)
    
    ;; Update station status
    (map-set monitoring-stations station-id (merge station {
      status: STATUS-CERTIFIED,
      certification-date: current-block,
      certification-expires: certification-expires
    }))
    
    ;; Update counters
    (unwrap! (update-station-status station-id old-status STATUS-CERTIFIED) ERR-INVALID-PARAMS)
    
    (ok true)
  )
)

;; Update station specifications
(define-public (update-station-specifications
  (station-id uint)
  (pm25-min uint) (pm25-max uint)
  (pm10-min uint) (pm10-max uint)
  (co2-min uint) (co2-max uint)
  (temp-min int) (temp-max int)
  (humidity-min uint) (humidity-max uint)
  (frequency uint) (accuracy uint)
)
  (let (
    (station (unwrap! (map-get? monitoring-stations station-id) ERR-STATION-NOT-FOUND))
  )
    (asserts! (or (is-eq tx-sender (var-get contract-owner))
                  (is-eq tx-sender (get operator station))) ERR-NOT-AUTHORIZED)
    
    (map-set station-specifications station-id {
      pm25-range-min: pm25-min,
      pm25-range-max: pm25-max,
      pm10-range-min: pm10-min,
      pm10-range-max: pm10-max,
      co2-range-min: co2-min,
      co2-range-max: co2-max,
      temperature-range-min: temp-min,
      temperature-range-max: temp-max,
      humidity-range-min: humidity-min,
      humidity-range-max: humidity-max,
      measurement-frequency: frequency,
      accuracy-rating: accuracy
    })
    
    (ok true)
  )
)

;; Record station measurement (update operational data)
(define-public (record-measurement (station-id uint) (measurement-quality-score uint))
  (let (
    (station (unwrap! (map-get? monitoring-stations station-id) ERR-STATION-NOT-FOUND))
    (operations (unwrap! (map-get? station-operations station-id) ERR-STATION-NOT-FOUND))
    (current-block stacks-block-height)
  )
    (asserts! (is-eq tx-sender (get operator station)) ERR-NOT-AUTHORIZED)
    (asserts! (is-eq (get status station) STATUS-CERTIFIED) ERR-STATION-NOT-CERTIFIED)
    (asserts! (<= measurement-quality-score u100) ERR-INVALID-PARAMS)
    
    ;; Update operational data
    (map-set station-operations station-id (merge operations {
      total-measurements: (+ (get total-measurements operations) u1),
      last-measurement: current-block
    }))
    
    (ok true)
  )
)

;; Record maintenance event
(define-public (record-maintenance 
  (station-id uint) 
  (maintenance-type uint)
  (description (string-ascii 100))
  (parts-replaced (string-ascii 50))
  (cost uint)
  (downtime-hours uint)
)
  (let (
    (station (unwrap! (map-get? monitoring-stations station-id) ERR-STATION-NOT-FOUND))
    (operations (unwrap! (map-get? station-operations station-id) ERR-STATION-NOT-FOUND))
    (current-block stacks-block-height)
    (maintenance-id (get total-measurements operations)) ;; Use measurement count as maintenance ID
  )
    (asserts! (or (is-eq tx-sender (var-get contract-owner))
                  (is-eq tx-sender (get operator station))) ERR-NOT-AUTHORIZED)
    (asserts! (and (>= maintenance-type u1) (<= maintenance-type u4)) ERR-INVALID-PARAMS)
    
    ;; Record maintenance
    (map-set maintenance-records {station-id: station-id, maintenance-id: maintenance-id} {
      maintenance-date: current-block,
      maintenance-type: maintenance-type,
      technician: tx-sender,
      description: description,
      parts-replaced: parts-replaced,
      cost: cost,
      downtime-hours: downtime-hours,
      verification-passed: true
    })
    
    ;; Update operational data
    (map-set station-operations station-id (merge operations {
      last-maintenance: current-block,
      next-maintenance-due: (+ current-block (var-get maintenance-period))
    }))
    
    (ok maintenance-id)
  )
)

;; Update station status (only contract owner)
(define-public (update-station-status-admin (station-id uint) (new-status uint))
  (let (
    (station (unwrap! (map-get? monitoring-stations station-id) ERR-STATION-NOT-FOUND))
    (old-status (get status station))
  )
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR-NOT-AUTHORIZED)
    (asserts! (and (>= new-status STATUS-PENDING) (<= new-status STATUS-MAINTENANCE)) ERR-INVALID-PARAMS)
    
    ;; Update station status
    (map-set monitoring-stations station-id (merge station {status: new-status}))
    
    ;; Update counters
    (unwrap! (update-station-status station-id old-status new-status) ERR-INVALID-PARAMS)
    
    (ok true)
  )
)

;; Certify operator (only contract owner)
(define-public (certify-operator 
  (operator principal)
  (operator-name (string-ascii 50))
  (license-number (string-ascii 30))
  (certification-period uint)
)
  (let (
    (current-block stacks-block-height)
  )
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR-NOT-AUTHORIZED)
    
    (map-set certified-operators operator {
      operator-name: operator-name,
      license-number: license-number,
      certification-date: current-block,
      certification-expires: (+ current-block certification-period),
      stations-operated: u0,
      violations: u0,
      active: true
    })
    
    (ok true)
  )
)

;; Update environmental conditions
(define-public (update-environmental-conditions
  (station-id uint)
  (wind-speed uint)
  (wind-direction uint)
  (temp-min int) (temp-max int)
  (precipitation uint)
  (urban-density uint)
  (terrain-type uint)
)
  (let (
    (station (unwrap! (map-get? monitoring-stations station-id) ERR-STATION-NOT-FOUND))
  )
    (asserts! (or (is-eq tx-sender (var-get contract-owner))
                  (is-eq tx-sender (get operator station))) ERR-NOT-AUTHORIZED)
    
    (map-set environmental-conditions station-id {
      typical-wind-speed: wind-speed,
      predominant-wind-direction: wind-direction,
      seasonal-temperature-min: temp-min,
      seasonal-temperature-max: temp-max,
      annual-precipitation: precipitation,
      pollution-sources-nearby: false, ;; Default
      urban-density: urban-density,
      terrain-type: terrain-type
    })
    
    (ok true)
  )
)

;; Update certification fee (only contract owner)
(define-public (set-certification-fee (new-fee uint))
  (begin
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR-NOT-AUTHORIZED)
    (asserts! (> new-fee u0) ERR-INVALID-PARAMS)
    (var-set certification-fee new-fee)
    (ok true)
  )
)

;; Transfer contract ownership
(define-public (transfer-ownership (new-owner principal))
  (begin
    (asserts! (is-eq tx-sender (var-get contract-owner)) ERR-NOT-AUTHORIZED)
    (var-set contract-owner new-owner)
    (ok true)
  )
)

;; title: air-monitoring-registry
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

