//
//  NewsAPI.swift
//  ModularNews
//
//  Created by Engin Bolat on 15.10.2025.
//

import Combine
import Foundation
import NetworkLayer
import CacheLayer
import LoggerLayer

final class JokeAPI {
    static let shared = JokeAPI()
    private let networkService: NetworkLayer
    private let cacheService: CacheLayer
   
    private init(
        networkService: NetworkLayer = NetworkLayer.shared,
        cacheService: CacheLayer = CacheLayer(cacheExpirationTime: AppConfiguration.cacheExpirationTime)
    ) {
        self.networkService = networkService
        self.cacheService = cacheService
    }
    
    /// Fetches a random joke from cache or API
    /// - Returns: Publisher that emits a single Joke
    func jokesPublisher() -> AnyPublisher<Joke, Never> {
        if let cachedJoke = cacheService.retrieve(Joke.self, forKey: CacheKeys.randomJoke.value) {
            LoggerLayer.shared.logInfo(LogMessages.Cache.cacheHit, category: .cache)
            return Just(cachedJoke).eraseToAnyPublisher()
        }
        
        return fetchJokeFromAPI()
    }
    
    /// Forces a refresh by bypassing cache and fetching from API
    /// - Returns: Publisher that emits a single Joke from API
    func refreshJoke() -> AnyPublisher<Joke, Never> {
        LoggerLayer.shared.logInfo("Force refresh - bypassing cache", category: .api)
        return fetchJokeFromAPI()
    }
    
    private func fetchJokeFromAPI() -> AnyPublisher<Joke, Never> {
        LoggerLayer.shared.logInfo(LogMessages.Cache.cacheMiss, category: .cache)
        LoggerLayer.shared.logInfo(LogMessages.API.apiCallStarted, category: .api)
        
        let endpoint = JokeEndpoints.getRandomJoke()
        return networkService.request(endpoint: endpoint, type: Joke.self)
        .retryWithStrategy(
            maxRetries: AppConfiguration.maxRetryAttempts,
            strategy: .exponential(maxDelay: AppConfiguration.maxRetryDelay),
            condition: .networkError
            )
            .handleEvents(receiveOutput: { [weak self] (joke: Joke) in
                self?.cacheService.cache(joke, forKey: CacheKeys.randomJoke.value)
                LoggerLayer.shared.logInfo(LogMessages.Cache.cacheSaved, category: .cache)
            })
            .catch { error -> Empty<Joke, Never> in
                LoggerLayer.shared.logError(LogMessages.API.apiCallFailed, category: .api)
                return Empty()
            }
            .eraseToAnyPublisher()
    }
     
    func getRandomJoke() -> AnyPublisher<Joke, Never> {
        return jokesPublisher()
    }
}
