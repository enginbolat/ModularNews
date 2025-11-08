//
//  Configuration.swift
//  ModularNews
//
//  Created by Engin Bolat on 16.10.2025.
//

import Foundation

enum ConfigurationKeys: String {
    case BaseURL = "BaseURL"
}

enum Configuration {
    static func value<T>(for key: String) -> T? {
        guard let url = Bundle.main.url(forResource: "Configuration", withExtension: "plist"),
              let data = try? Data(contentsOf: url),
              let plist = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil) as? [String: Any] else {
            print("HATA: Configuration.plist bulunamadı veya okunamadı.")
            return nil
        }
        return plist[key] as? T
        
    }
}
