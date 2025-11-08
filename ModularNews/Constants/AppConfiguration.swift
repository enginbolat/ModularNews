//
//  AppConfiguration.swift
//  DadJokes
//
//  Created by Engin Bolat on 14.10.2025.
//

import Foundation
import LoggerLayer

enum AppConfiguration {
    
    // MARK: - Network Configuration
    static let baseURL: String = Configuration.value(for: ConfigurationKeys.BaseURL.rawValue) ?? ""
    static let requestTimeout: TimeInterval = 30.0
    
    // MARK: - Cache Configuration
    static let cacheExpirationTime: TimeInterval = 24 * 60 * 60 // 24 hours
    static let maxCacheSize: Int = 50 * 1024 * 1024 // 50 MB
    
    // MARK: - Retry Configuration
    static let maxRetryAttempts = 3
    static let retryDelayMultiplier: Double = 0.5
    static let maxRetryDelay: TimeInterval = 5.0
    
    // MARK: - UI Configuration
    static let defaultAnimationDuration: Double = 0.3
    static let loadingTimeout: TimeInterval = 10.0
    
    // MARK: - Logging Configuration
    static let enableDetailedLogging = true
    static let logLevel: LogLevel = .info
}
