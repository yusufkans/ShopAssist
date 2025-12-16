//
//  Question.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import Foundation

/// A single question description loaded from JSON.
public struct Question: Identifiable, Decodable {
    public enum QuestionType: String, Decodable { case single, multiple, open }

    public let id: String
    public let text: String
    public let type: QuestionType
    public let options: [AnswerOption]? // nil for open‑ended questions
}

/// The root of the JSON describing the questionnaire.
public struct Questionnaire: Decodable {
    public let questions: [Question]
}
