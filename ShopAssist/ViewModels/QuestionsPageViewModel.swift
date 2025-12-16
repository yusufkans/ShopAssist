//
//  QuestionsPageViewModel.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//


import SwiftUI
import Combine

/// Handles the full flow of multiple questions.
public final class QuestionsPageViewModel: ObservableObject {

    // Nested type representing an answer (closed or open)
    public enum UserAnswer: Hashable {
        case option(AnswerOption)
        case open(String)
    }

    @Published private(set) var currentIndex: Int = 0
    @Published public private(set) var currentCardVM: QuestionCardViewModel = .init()
    @Published public private(set) var canProceed: Bool = false
    @Published public var finished: Bool = false

    public let questions: [Question]
    private(set) public var answers: [String: UserAnswer] = [:] // keyed by question.id
    private var cancellables = Set<AnyCancellable>()

    public init(questions: [Question]) {
        self.questions = questions
        configureCardVM()
    }

    /// Persists answer from the internal cardVM and moves forward.
    public func goToNext() {
        saveAnswer()
        if currentIndex < questions.endIndex - 1 {
            currentIndex += 1
            configureCardVM()
        } else {
            finished = true
        }
    }

    /// Updates selection when user taps an option (delegated by the card view)
    public func select(_ option: AnswerOption) { currentCardVM.select(option) }
    public func updateOpenAnswer(_ text: String) { currentCardVM.updateOpenAnswer(text) }

    private func configureCardVM() {
        currentCardVM = .init()
        observeAnswerChanges()
        updateCanProceed()
    }

    private func observeAnswerChanges() {
        // Cancel previous observers
        cancellables.removeAll()
        
        // Observe changes to selected option
        // dropFirst() skips the initial value, receive(on:) ensures we get the updated value
        currentCardVM.$selected
            .dropFirst()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.updateCanProceed()
            }
            .store(in: &cancellables)
        
        // Observe changes to open answer text
        currentCardVM.$openAnswer
            .dropFirst()
            .receive(on: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.updateCanProceed()
            }
            .store(in: &cancellables)
    }
    
    private func updateCanProceed() {
        canProceed = currentCardVM.hasAnswer
    }

    private func saveAnswer() {
        let q = questions[currentIndex]
        if let selected = currentCardVM.selected {
            answers[q.id] = .option(selected)
        } else if !currentCardVM.openAnswer.trimmingCharacters(in: .whitespaces).isEmpty {
            answers[q.id] = .open(currentCardVM.openAnswer)
        }
    }
}
