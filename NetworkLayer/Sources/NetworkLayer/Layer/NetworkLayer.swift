// The Swift Programming Language
// https://docs.swift.org/swift-book

import Combine
import Foundation

protocol NetworkLayerProtocol {
    var session: URLSession { get }
    
    func request<T: Decodable>(endpoint: Endpoint, type: T.Type) -> AnyPublisher<T, Error>
}

public final class NetworkLayer: NetworkLayerProtocol {
    @MainActor public static let shared = NetworkLayer()
    public  let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    public func request<T>(endpoint: any Endpoint, type: T.Type) -> AnyPublisher<T, any Error> where T : Decodable {
        guard let url = endpoint.url else {
            return Fail(error: NetworkError.invalidURL).eraseToAnyPublisher()
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.rawValue
        request.httpBody = endpoint.body
        endpoint.headers?.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        return session.dataTaskPublisher(for: request)
            .tryMap { data, response in
                guard let httpResponse = response as? HTTPURLResponse else {
                    throw NetworkError.invalidResponse
                }
                guard(200...299).contains(httpResponse.statusCode) else {
                    throw NetworkError.serverError(statusCode: httpResponse.statusCode)
                }
                return data
            }
            .decode(type: T.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .handleEvents(receiveCompletion: { completion in
                if case .failure(let error) = completion {
                    // Global error handling - burada error notification manager'ı çağırabiliriz
                    DispatchQueue.main.async {
                        NotificationCenter.default.post(
                            name: NSNotification.Name("NetworkError"),
                            object: nil,
                            userInfo: ["error": error]
                        )
                    }
                }
            })
            .eraseToAnyPublisher()
    }
}
