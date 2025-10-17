
AirNFT is a decentralized platform for creating NFTs that serve as proof of verified air quality monitoring data. Built on the Stacks blockchain using Clarity smart contracts, this system enables the certification and verification of environmental air quality measurements through blockchain technology.

## 🌟 Features

### Core Functionality
- **Air Quality NFTs**: Create unique NFTs representing verified air quality measurements
- **Monitoring Station Registry**: Comprehensive tracking of certified air monitoring stations
- **Data Verification**: Cryptographic proof of authentic air quality measurements
- **Location-based Tracking**: GPS coordinates for precise monitoring location verification
- **Historical Records**: Immutable blockchain storage of air quality data over time

### Environmental Impact
- **Pollution Tracking**: Monitor air pollutants including PM2.5, PM10, CO2, NO2, and O3
- **Health Metrics**: Air Quality Index (AQI) calculations and health impact assessments
- **Transparency**: Public access to verified environmental data
- **Regulatory Compliance**: Support for environmental reporting and compliance requirements

## 📁 Project Structure

```
airnft/
├── contracts/
│   ├── air-quality-nft.clar          # Main NFT contract
│   └── air-monitoring-registry.clar  # Station registry and verification
├── tests/
├── settings/
├── Clarinet.toml
├── package.json
└── README.md
```

## 🔧 Smart Contracts

### 1. Air Quality NFT Contract (`air-quality-nft.clar`)
The primary NFT contract handling:
- NFT minting for air quality certificates
- Metadata storage for measurements and locations
- Ownership transfers and marketplace functionality
- Historical data linking and verification
- Token standards compliance (SIP-009)

### 2. Air Monitoring Registry Contract (`air-monitoring-registry.clar`)
Station management contract for:
- Monitoring station registration and certification
- Device calibration and maintenance tracking
- Data validator network management
- Quality assurance and verification protocols
- Station performance and reliability metrics

## 🚀 Getting Started

### Prerequisites
- [Clarinet](https://docs.hiro.so/clarinet) installed
- Node.js (for testing framework)
- Git

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd airnft
```

2. Install dependencies:
```bash
npm install
```

3. Check contract syntax:
```bash
clarinet check
```

4. Run tests:
```bash
clarinet test
```

## 💡 How It Works

### Air Quality Measurement Process
1. **Station Registration**: Certified monitoring stations register on the platform
2. **Data Collection**: Stations collect air quality measurements with timestamps
3. **Data Verification**: Measurements are validated by certified operators
4. **NFT Minting**: Verified data is used to mint unique Air Quality NFTs
5. **Public Access**: NFTs provide transparent, immutable proof of air quality

### NFT Metadata Structure
Each Air Quality NFT contains:
- **Location Data**: GPS coordinates and address information
- **Measurement Data**: Pollutant levels (PM2.5, PM10, CO2, NO2, O3)
- **Quality Metrics**: Air Quality Index (AQI) and health impact ratings
- **Temporal Data**: Measurement timestamp and collection period
- **Station Info**: Monitoring station ID and certification details
- **Verification**: Cryptographic proof of data authenticity

## 🔒 Security Features

- **Operator Verification**: Only certified operators can register stations
- **Data Integrity**: Cryptographic hashing ensures measurement authenticity
- **Access Controls**: Role-based permissions for critical functions
- **Audit Trail**: Complete history of all measurements and verifications
- **Station Authentication**: Hardware-level authentication for monitoring devices

## 📊 Key Data Structures

### Air Quality Measurement
```clarity
{
  measurement-id: uint,
  station-id: uint,
  timestamp: uint,
  location: {latitude: int, longitude: int},
  pm25: uint,           ; PM2.5 in µg/m³
  pm10: uint,           ; PM10 in µg/m³
  co2: uint,            ; CO2 in ppm
  no2: uint,            ; NO2 in µg/m³
  o3: uint,             ; O3 in µg/m³
  aqi: uint,            ; Air Quality Index
  temperature: int,     ; Temperature in Celsius * 100
  humidity: uint,       ; Humidity percentage * 100
  verified: bool
}
```

### Monitoring Station
```clarity
{
  station-id: uint,
  name: (string-ascii 50),
  location: (string-ascii 100),
  latitude: int,
  longitude: int,
  operator: principal,
  certified: bool,
  installation-date: uint,
  last-calibration: uint,
  next-maintenance: uint,
  measurement-count: uint,
  reliability-score: uint
}
```

## 🌍 Environmental Benefits

AirNFT promotes environmental awareness by:
- **Data Transparency**: Making air quality data publicly accessible
- **Regulatory Support**: Providing verified data for environmental compliance
- **Community Engagement**: Enabling citizens to access local air quality information
- **Research Facilitation**: Supporting scientific research with verified datasets
- **Health Protection**: Helping communities make informed decisions about air quality

## 📈 Use Cases

### Public Health Organizations
- Monitor air quality trends in urban areas
- Create health advisory systems based on verified data
- Track pollution sources and their impact over time
- Generate compliance reports for regulatory agencies

### Environmental Research
- Access verified historical air quality datasets
- Study correlation between pollution and health outcomes
- Track effectiveness of environmental policies
- Monitor climate change impacts on air quality

### Real Estate & Urban Planning
- Provide air quality certificates for properties
- Support urban planning with environmental data
- Enable location-based air quality assessments
- Create environmental impact studies

### Regulatory Compliance
- Generate verified reports for environmental agencies
- Demonstrate compliance with air quality standards
- Provide auditable environmental monitoring records
- Support legal proceedings with authenticated data

## 🛠️ Development

### Running Tests
```bash
# Check all contracts
clarinet check

# Run specific tests
clarinet test tests/air-quality-nft_test.ts

# Run all tests
clarinet test
```

### Deployment
```bash
# Deploy to devnet
clarinet integrate

# Deploy to testnet
clarinet deploy --testnet

# Deploy to mainnet
clarinet deploy --mainnet
```

## 🔗 Integration

### API Endpoints
The platform supports integration with:
- Environmental monitoring APIs
- Government air quality databases
- IoT sensor networks
- Mobile applications
- Web dashboards

### Data Standards
- EPA Air Quality Index standards
- WHO air quality guidelines
- ISO environmental monitoring standards
- OpenAQ data format compatibility

## 📜 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## 📞 Support

For questions and support:
- Create an issue on GitHub
- Join our Discord community
- Check the documentation
- Contact environmental data partners

## 🔬 Technical Specifications

### Measurement Precision
- PM2.5/PM10: 1 µg/m³ precision
- CO2: 1 ppm precision  
- NO2/O3: 1 µg/m³ precision
- Temperature: 0.01°C precision
- Humidity: 0.01% precision

### Update Frequency
- Real-time measurements: Every 5 minutes
- NFT minting: Hourly aggregated data
- Station maintenance: Monthly verification
- Calibration cycles: Quarterly requirements

---

**Disclaimer**: AirNFT provides environmental monitoring tools for informational purposes. Users should consult official environmental agencies for health advisories and regulatory compliance requirements.