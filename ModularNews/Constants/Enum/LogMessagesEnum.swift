//
//  LogMessagesEnum.swift
//  ModularNews
//
//  Created by Engin Bolat on 15.10.2025.
//

enum LogMessages {
    
    // MARK: - Network Messages
    enum Network {
        static let requestStarted = "Starting network request"
        static let requestCompleted = "Network request completed successfully"
        static let requestFailed = "Network request failed"
        static let noInternetConnection = "No internet connection available"
        static let timeoutError = "Network request timed out"
        static let invalidURL = "Invalid URL provided"
        static let serverError = "Server returned error"
    }
    
    // MARK: - Cache Messages
    enum Cache {
        static let cacheHit = "Cache hit - data retrieved from cache"
        static let cacheMiss = "Cache miss - data not found in cache"
        static let cacheSaved = "Data saved to cache successfully"
        static let cacheExpired = "Cache data has expired"
        static let cacheCleared = "Cache cleared successfully"
        static let cacheError = "Cache operation failed"
        static let cacheSizeExceeded = "Cache size limit exceeded"
    }
    
    // MARK: - API Messages
    enum API {
        static let apiCallStarted = "API call started"
        static let apiCallCompleted = "API call completed successfully"
        static let apiCallFailed = "API call failed"
        static let invalidResponse = "Invalid API response received"
        static let decodingFailed = "Failed to decode API response"
        static let rateLimitExceeded = "API rate limit exceeded"
        static let unauthorizedAccess = "Unauthorized API access"
    }
    
    // MARK: - UI Messages
    enum UI {
        static let viewDidLoad = "View loaded successfully"
        static let viewWillAppear = "View will appear"
        static let viewDidAppear = "View did appear"
        static let viewWillDisappear = "View will disappear"
        static let viewDidDisappear = "View did disappear"
        static let buttonTapped = "Button tapped"
        static let navigationPerformed = "Navigation performed"
        static let dataRefreshed = "Data refreshed successfully"
        static let loadingStarted = "Loading started"
        static let loadingCompleted = "Loading completed"
        static let errorOccurred = "Error occurred in UI"
    }
    
    // MARK: - General Messages
    enum General {
        static let appLaunched = "Application launched"
        static let appTerminated = "Application terminated"
        static let memoryWarning = "Memory warning received"
        static let backgroundMode = "App entered background mode"
        static let foregroundMode = "App entered foreground mode"
        static let configurationChanged = "Configuration changed"
        static let userAction = "User performed action"
        static let systemEvent = "System event occurred"
    }
}
