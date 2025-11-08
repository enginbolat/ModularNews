# NetworkLayer

A modular network layer for handling HTTP requests with Combine publishers.

## Version
0.1.0

## Description
NetworkLayer provides a clean and modular approach to network requests using Combine publishers. It includes error handling, response validation, and automatic JSON decoding.

## Features
- Combine-based network requests
- Automatic JSON decoding
- Error handling with custom NetworkError types
- HTTP method support (GET, POST, PUT, DELETE)
- Customizable headers and request body

## Usage
```swift
import NetworkLayer

// Create an endpoint
struct NewsEndpoint: Endpoint {
    var baseURL: String { "https://api.example.com" }
    var path: String { "/news" }
    var method: HTTPMethod { .get }
    var headers: [String: String]? { nil }
    var body: Data? { nil }
}

// Make a request
NetworkLayer.shared.request(endpoint: NewsEndpoint(), type: NewsResponse.self)
    .sink(
        receiveCompletion: { completion in
            // Handle completion
        },
        receiveValue: { response in
            // Handle response
        }
    )
    .store(in: &cancellables)
```

## Requirements
- iOS 16.0+
- macOS 15.0+
- Swift 6.2+
