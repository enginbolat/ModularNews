# ModularNews

A modular iOS/macOS news application built with Swift Package Manager.

## Version
0.1.0

## Description
ModularNews is a demonstration project showcasing a modular architecture using Swift Package Manager. The project is divided into separate, reusable packages that can be developed, tested, and maintained independently.

## Architecture

The project consists of four main layers:

### 🚀 NetworkLayer
- HTTP request handling with Combine publishers
- Automatic JSON decoding
- Error handling and response validation
- Support for different HTTP methods

### 💾 CacheLayer  
- Data persistence and retrieval
- Memory and disk caching
- Customizable expiration policies
- Thread-safe operations

### 🎨 DesignSystem
- Reusable UI components
- Consistent color palette and typography
- Spacing and layout utilities
- Dark mode support

### 📝 LoggerLayer
- Application debugging and monitoring
- Multiple log levels
- Console and file output
- Performance monitoring

## Project Structure

```
ModularNews/
├── Package.swift                 # Main SPM configuration
├── README.md                     # This file
├── ModularNews/                  # Main app source code
│   ├── ModularNewsApp.swift
│   ├── ContentView.swift
│   ├── View/
│   ├── ViewModel/
│   ├── Model/
│   ├── Service/
│   └── Extensions/
├── NetworkLayer/                 # Network layer package
│   ├── Package.swift
│   ├── README.md
│   └── Sources/NetworkLayer/
├── CacheLayer/                   # Cache layer package
│   ├── Package.swift
│   ├── README.md
│   └── Sources/CacheLayer/
├── DesignSystem/                 # Design system package
│   ├── Package.swift
│   ├── README.md
│   └── Sources/DesignSystem/
└── LoggerLayer/                  # Logger layer package
    ├── Package.swift
    ├── README.md
    └── Sources/LoggerLayer/
```

## Getting Started

### Prerequisites
- Xcode 15.0+
- iOS 16.0+ / macOS 15.0+
- Swift 6.2+

### Installation

1. Clone the repository:
```bash
git clone https://github.com/yourusername/ModularNews.git
cd ModularNews
```

2. Open the project in Xcode:
```bash
open Package.swift
```

3. Build and run the project:
- Select your target device/simulator
- Press Cmd+R to build and run

### Using Individual Packages

You can also use individual packages in your own projects:

```swift
// Package.swift
dependencies: [
    .package(path: "../NetworkLayer"),
    .package(path: "../CacheLayer"),
    .package(path: "../DesignSystem"),
    .package(path: "../LoggerLayer")
]
```

## Development

### Building All Packages
```bash
swift build
```

### Running Tests
```bash
swift test
```

### Adding New Packages
1. Create a new directory for your package
2. Add Package.swift configuration
3. Update the main Package.swift to include the new package
4. Add appropriate dependencies

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Built with Swift Package Manager
- Uses Combine for reactive programming
- Follows iOS/macOS Human Interface Guidelines
