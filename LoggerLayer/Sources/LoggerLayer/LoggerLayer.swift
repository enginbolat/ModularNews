//
//  LoggerLayer.swift
//  DadJokes
//
//  Created by Engin Bolat on 14.10.2025.
//

import Foundation

public enum LogLevel {
    case info
    case warning
    case error
    case debug
}

public enum LogCategory {
    case network
    case cache
    case ui
    case api
    case general
}

public class LoggerLayer {
    @MainActor public static let shared = LoggerLayer()
    
    init() {}
    
    // MARK: - Public Methods
    
    public func log(_ message: String, level: LogLevel = .info, category: LogCategory = .general) {
        let formattedMessage = formatMessage(message, level: level, category: category)
        print(formattedMessage)
    }
    
    public func logError(_ message: String, category: LogCategory = .general) {
        log(message, level: .error, category: category)
    }
    
    public func logWarning(_ message: String, category: LogCategory = .general) {
        log(message, level: .warning, category: category)
    }
    
    public func logInfo(_ message: String, category: LogCategory = .general) {
        log(message, level: .info, category: category)
    }
    
    public func logDebug(_ message: String, category: LogCategory = .general) {
        log(message, level: .debug, category: category)
    }
    
    // MARK: - Private Methods
    
    private func formatMessage(_ message: String, level: LogLevel, category: LogCategory) -> String {
        let timestamp = DateFormatter.localizedString(from: Date(), dateStyle: .none, timeStyle: .medium)
        let emoji = getEmoji(for: level, category: category)
        let prefix = getPrefix(for: level, category: category)
        
        return "[\(timestamp)] \(emoji) \(prefix): \(message)"
    }
    
    private func getEmoji(for level: LogLevel, category: LogCategory) -> String {
        switch (level, category) {
        case (.error, .network):
            return "🌐❌"
        case (.error, .cache):
            return "💾❌"
        case (.error, .api):
            return "🔌❌"
        case (.error, .ui):
            return "🎨❌"
        case (.error, .general):
            return "❌"
            
        case (.warning, .network):
            return "🌐⚠️"
        case (.warning, .cache):
            return "💾⚠️"
        case (.warning, .api):
            return "🔌⚠️"
        case (.warning, .ui):
            return "🎨⚠️"
        case (.warning, .general):
            return "⚠️"
            
        case (.info, .network):
            return "🌐ℹ️"
        case (.info, .cache):
            return "💾ℹ️"
        case (.info, .api):
            return "🔌ℹ️"
        case (.info, .ui):
            return "🎨ℹ️"
        case (.info, .general):
            return "ℹ️"
            
        case (.debug, .network):
            return "🌐🐛"
        case (.debug, .cache):
            return "💾🐛"
        case (.debug, .api):
            return "🔌🐛"
        case (.debug, .ui):
            return "🎨🐛"
        case (.debug, .general):
            return "🐛"
        }
    }
    
    private func getPrefix(for level: LogLevel, category: LogCategory) -> String {
        switch (level, category) {
        case (.error, .network):
            return "Network Error"
        case (.error, .cache):
            return "Cache Error"
        case (.error, .api):
            return "API Error"
        case (.error, .ui):
            return "UI Error"
        case (.error, .general):
            return "Error"
            
        case (.warning, .network):
            return "Network Warning"
        case (.warning, .cache):
            return "Cache Warning"
        case (.warning, .api):
            return "API Warning"
        case (.warning, .ui):
            return "UI Warning"
        case (.warning, .general):
            return "Warning"
            
        case (.info, .network):
            return "Network Info"
        case (.info, .cache):
            return "Cache Info"
        case (.info, .api):
            return "API Info"
        case (.info, .ui):
            return "UI Info"
        case (.info, .general):
            return "Info"
            
        case (.debug, .network):
            return "Network Debug"
        case (.debug, .cache):
            return "Cache Debug"
        case (.debug, .api):
            return "API Debug"
        case (.debug, .ui):
            return "UI Debug"
        case (.debug, .general):
            return "Debug"
        }
    }
}
