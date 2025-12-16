//
//  QuestionCardViewModel.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

public final class QuestionCardViewModel: ObservableObject, OptionSelectable {
    // Published properties reflect choice & custom input
    @Published public private(set) var selected: AnswerOption?
    @Published public var openAnswer: String = ""

    public init(initialSelection: AnswerOption? = nil,
                initialOpenAnswer: String = "") {
        self.selected    = initialSelection
        self.openAnswer  = initialOpenAnswer
    }

    // Toggle selection logic
    public func select(_ option: AnswerOption) {
        selected = (selected == option) ? nil : option
    }

    public func updateOpenAnswer(_ text: String) {
        openAnswer = text
    }
}
