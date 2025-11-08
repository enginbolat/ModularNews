//
//  NetworkErrorManager.swift
//  NetworkLayer
//
//  Created by Engin Bolat on 16.10.2025.
//

import SwiftUI
import Combine

public protocol ErrorNotificationManagerProtocol: ObservableObject {
    var showError: Bool { get }
    var errorMessage: String { get }
    
    func showError(message: String)
    func dismissError()
}

public final class ErrorNotificationManager: ErrorNotificationManagerProtocol {
    public nonisolated(unsafe) static let shared = ErrorNotificationManager()
    
    @Published public var showError: Bool = false
    @Published public var errorMessage: String = ""
    
    var cancellables: Set<AnyCancellable> = []
    
    init() {
        setupNotificationObserver()
    }
    
    private func setupNotificationObserver() {
        NotificationCenter.default.publisher(for: NSNotification.Name("NetworkError"))
            .receive(on: DispatchQueue.main)
            .sink { [weak self] notification in
                self?.showError()
            }
            .store(in: &cancellables)
    }
    
    public func showError(message: String = "Oops... there is an error") {
        self.errorMessage = message
        self.showError = true
    }
    
    public func dismissError() {
        self.showError = false
        self.errorMessage = ""
    }
}

