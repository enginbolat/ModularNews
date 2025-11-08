// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation
import Combine

struct CacheItem<T: Codable>: Codable {
    let data: T
    let timestamp: Date
    let expirationTime: TimeInterval
}

public protocol CacheLayerProtocol {
    func cache<T: Codable>(_ object: T, forKey key: String)
    func retrieve<T: Codable>(_ type: T.Type, forKey key: String) -> T?
    func remove(forKey key: String)
    func clearAll()
}

public final class CacheLayer: CacheLayerProtocol {
    @Published var isCached: Bool = false
    private let queue = DispatchQueue(label: "cache.queue", attributes: .concurrent)
    
    private let documentsDirectory: URL
    private let cacheExpirationTime: TimeInterval
    
    public init(cacheExpirationTime: TimeInterval) {
        documentsDirectory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        self.cacheExpirationTime = cacheExpirationTime
    }
    
    public func cache<T: Codable>(_ object: T, forKey key: String) {
        let cacheItem = CacheItem(
             data: object,
             timestamp: Date(),
             expirationTime: cacheExpirationTime
        )
        
        do {
            let data = try JSONEncoder().encode(cacheItem)
            let fileURL = documentsDirectory.appendingPathComponent("\(key).json")
            try data.write(to: fileURL)
            
            queue.async(flags: .barrier) {
                self.isCached = true
            }
        } catch {
            print("Caching Error: \(error)")
        }
    }
    
    public func retrieve<T: Codable>(_ type: T.Type, forKey key: String) -> T? {
        let fileUrl = documentsDirectory.appendingPathComponent("\(key).json")
        
        guard FileManager.default.fileExists(atPath: fileUrl.path) else {
            return nil
        }
        
        do {
            let data = try Data(contentsOf: fileUrl)
            let cacheItem = try JSONDecoder().decode(CacheItem<T>.self, from: data)
            
            let now = Date()
            let expirationDate = cacheItem.timestamp.addingTimeInterval(cacheItem.expirationTime)
            
            
            if now > expirationDate {
                // Expire olmuş, dosyayı sil
                try FileManager.default.removeItem(at: fileUrl)
                return nil
            }
                    
                    // 5. Fresh data döndür
            return cacheItem.data
        } catch {
            print("Retrieve error: \(error)")
            return nil
        }
            
    }
    
    public func remove(forKey key: String) {
        let fileURL = documentsDirectory.appendingPathComponent("\(key).json")
        
        do {
            if FileManager.default.fileExists(atPath: fileURL.path) {
                try FileManager.default.removeItem(at: fileURL)
            }
        } catch {
            print("Remove error: \(error)")
        }
    }
    
    public func clearAll() {
        do {
            let fileURLs = try FileManager.default.contentsOfDirectory(at: documentsDirectory, includingPropertiesForKeys: nil)
            
            for fileURL in fileURLs {
                if fileURL.pathExtension == "json" {
                    try FileManager.default.removeItem(at: fileURL)
                }
            }
        } catch {
            print("Clear all error: \(error)")
        }
    }
}
