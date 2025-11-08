//
//  HomeViewModel.swift
//  DadJokes
//
//  Created by Engin Bolat on 14.10.2025.
//

import Foundation
import Combine
import LoggerLayer

protocol HomeViewModelProtocol: ObservableObject {
    var joke: Joke? { get }
    func fetchJoke()
    func refreshJoke()
}

final class HomeViewModel: HomeViewModelProtocol {
    @Published var joke: Joke? = nil
    @Published var loading: Bool = false

    private var cancellables: Set<AnyCancellable> = []
    
    func fetchJoke() {
        LoggerLayer.shared.logInfo(LogMessages.UI.loadingStarted, category: .ui)
        loading = true
        
        JokeAPI.shared.jokesPublisher()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] joke in
                self?.joke = joke
                self?.loading = false
                LoggerLayer.shared.logInfo(LogMessages.UI.loadingCompleted, category: .ui)
            }
            .store(in: &cancellables)
    }
    
    func refreshJoke() {
        LoggerLayer.shared.logInfo(LogMessages.UI.loadingStarted, category: .ui)
        loading = true
        
        JokeAPI.shared.refreshJoke()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] joke in
                self?.joke = joke
                self?.loading = false
                LoggerLayer.shared.logInfo(LogMessages.UI.loadingCompleted, category: .ui)
            }
            .store(in: &cancellables)
    }
}
