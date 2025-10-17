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
