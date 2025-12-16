//
//  HomePageViewModel.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

public final class HomePageViewModel: ObservableObject {
    // Published for UI binding
    @Published public var selectedCategory: SearchCategory?
    @Published public var customQuery: String = ""

    public let categories: [SearchCategory]
    private let repository: QuestionRepository

    public init(categories: [SearchCategory] = [], repository: QuestionRepository) {
        self.categories = categories
        self.repository = repository
    }

    public func select(_ category: SearchCategory) {
        selectedCategory = (selectedCategory == category) ? nil : category
    }
    
    public func loadQuestionsPageViewModel() throws -> QuestionsPageViewModel {
        let questionnaire = try repository.fetchQuestionnaire()
        return QuestionsPageViewModel(questions: questionnaire.questions)
    }
}
