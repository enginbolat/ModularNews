//
//  CacheKeys.swift
//  ModularNews
//
//  Created by Engin Bolat on 15.10.2025.
//

enum CacheKeys: String {
    case randomJoke = "random_joke"
    
    var value: String {
        self.rawValue
    }
}
