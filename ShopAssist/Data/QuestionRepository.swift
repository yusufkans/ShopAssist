//
//  QuestionRepository.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 16.12.2025.
//

import Foundation

/// Abstraction for sourcing questionnaire content.
public protocol QuestionRepository {
    func fetchQuestionnaire() throws -> Questionnaire
}

/// Loads questionnaire JSON from the app bundle.
public struct LocalQuestionRepository: QuestionRepository {
    private let filename: String
    private let bundle: Bundle

    public init(filename: String = "car_questions", bundle: Bundle = .main) {
        self.filename = filename
        self.bundle = bundle
    }

    public func fetchQuestionnaire() throws -> Questionnaire {
        try JSONLoader.load(filename, bundle: bundle)
    }
}
