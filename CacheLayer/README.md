# CacheLayer

A modular caching layer for data persistence and retrieval.

## Version
0.1.0

## Description
CacheLayer provides a simple and efficient way to cache data in your iOS/macOS applications. It supports both memory and disk caching with customizable expiration policies.

## Features
- Memory and disk caching
- Customizable expiration policies
- Thread-safe operations
- Automatic cache cleanup
- Support for different data types

## Usage
```swift
import CacheLayer

// Cache data
CacheLayer.shared.set("key", value: "Hello World", expiration: .seconds(300))

// Retrieve data
if let cachedValue = CacheLayer.shared.get("key") as? String {
    print(cachedValue) // "Hello World"
}

// Remove data
CacheLayer.shared.remove("key")

// Clear all cache
CacheLayer.shared.clear()
```

## Requirements
- iOS 16.0+
- macOS 15.0+
- Swift 6.2+
