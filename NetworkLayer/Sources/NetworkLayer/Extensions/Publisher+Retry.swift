//
//  Publisher+Retry.swift
//  DadJokes
//
//  Created by Engin Bolat on 14.10.2025.
//

import Foundation
import Combine
import LoggerLayer
import NetworkLayer

// MARK: - Retry Strategy Enums
public enum RetryStrategy {
    case fixed(delay: TimeInterval)
    case exponential(maxDelay: TimeInterval)
    case linear(maxDelay: TimeInterval)
}

public enum RetryCondition {
    case networkError
    case serverError
    case timeoutError
    case allErrors
}

// MARK: - Publisher Extension
public extension Publisher {
    func retryWithStrategy(
        maxRetries: Int = 3,
        strategy: RetryStrategy = .exponential(maxDelay: 5.0),
        condition: RetryCondition = .networkError
    ) -> AnyPublisher<Output, Failure> {
        
        return self.catch { error -> AnyPublisher<Output, Failure> in
            guard shouldRetry(error: error, condition: condition) else {
                return Fail(error: error).eraseToAnyPublisher()
            }
            
            guard maxRetries > 0 else {
                return Fail(error: error).eraseToAnyPublisher()
            }
            
            let delay = calculateDelay(strategy: strategy, attempt: maxRetries)
            print("🌎 Retrying \(maxRetries)th time")
            
            return Just(())
                .delay(for: .seconds(delay), scheduler: DispatchQueue.main)
                .flatMap { _ in self }
                .retryWithStrategy(
                    maxRetries: maxRetries - 1,
                    strategy: strategy,
                    condition: condition
                )
                .eraseToAnyPublisher()
        }
        .eraseToAnyPublisher()
    }
    
    private func shouldRetry(error: Error, condition: RetryCondition) -> Bool {
        switch condition {
        case .networkError:
            return error is NetworkError
        case .serverError:
            if let networkError = error as? NetworkError,
               case .serverError(let statusCode) = networkError {
                return statusCode >= 500
            }
            return false
        case .timeoutError:
            return error.localizedDescription.contains("timeout")
        case .allErrors:
            return true
        }
    }
    
    private func calculateDelay(strategy: RetryStrategy, attempt: Int) -> TimeInterval {
        switch strategy {
        case .fixed(let delay):
            return delay
        case .exponential(let maxDelay):
            let calculatedDelay = pow(2.0, Double(attempt)) * 0.5
            return Swift.min(calculatedDelay, maxDelay)
        case .linear(let maxDelay):
            let calculatedDelay = Double(attempt) * 0.5
            return Swift.min(calculatedDelay, maxDelay)
        }
    }
}
