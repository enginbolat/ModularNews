# LoggerLayer

A modular logging layer for application debugging and monitoring.

## Version
0.1.0

## Description
LoggerLayer provides a flexible and powerful logging system for iOS/macOS applications. It supports multiple log levels, different output destinations, and customizable formatting.

## Features
- Multiple log levels (debug, info, warning, error)
- Console and file output
- Customizable log formatting
- Thread-safe logging
- Performance monitoring
- Crash reporting integration

## Usage
```swift
import LoggerLayer

// Basic logging
LoggerLayer.shared.debug("Debug message")
LoggerLayer.shared.info("Info message")
LoggerLayer.shared.warning("Warning message")
LoggerLayer.shared.error("Error message")

// Logging with context
LoggerLayer.shared.info("User logged in", context: ["userId": "123", "timestamp": Date()])

// Performance logging
LoggerLayer.shared.performance("API Request", duration: 1.5)

// Error logging with error object
LoggerLayer.shared.error("Network error", error: networkError)
```

## Requirements
- iOS 16.0+
- macOS 15.0+
- Swift 6.2+
