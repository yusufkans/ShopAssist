//
//  AppContainer.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 16.12.2025.
//

import Foundation

/// Central place to wire dependencies for the app.
struct AppContainer {
    let questionRepository: QuestionRepository

    init(questionRepository: QuestionRepository = LocalQuestionRepository()) {
        self.questionRepository = questionRepository
    }

    func makeHomePageViewModel() -> HomePageViewModel {
        HomePageViewModel(
            categories: defaultCategories,
            repository: questionRepository
        )
    }

    private var defaultCategories: [SearchCategory] {
        [
            SearchCategory("Araba"),
            SearchCategory("Telefon"),
            SearchCategory("Bilgisayar"),
            SearchCategory("Kulaklık"),
            SearchCategory("Tablet"),
            SearchCategory("Akıllı Saat")
        ]
    }
}
