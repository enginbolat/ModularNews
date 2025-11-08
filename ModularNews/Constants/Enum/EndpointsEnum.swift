//
//  EndpointsEnum.swift
//  ModularNews
//
//  Created by Engin Bolat on 15.10.2025.
//

import Foundation
import NetworkLayer

struct JokeEndpoint: Endpoint {
    let baseURL: String
    let path: String
    let method: HTTPMethod
    let headers: [String: String]?
    let body: Data?
}

struct JokeEndpoints {
    static func getRandomJoke() -> Endpoint {
        return JokeEndpoint(
            baseURL: AppConfiguration.baseURL,
            path: "/",
            method: .get,
            headers: ["Accept": "application/json"],
            body: nil
        )
    }
}
