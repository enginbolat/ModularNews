//
//  Joke.swift
//  ModularNews
//
//  Created by Engin Bolat on 15.10.2025.
//

struct Joke: Codable {
    let id: String
    let joke: String
    let status: Int
    
    enum CodingKeys: String, CodingKey {
        case id, joke, status
    }
}
