//
//  OptionSelectable.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import Foundation

public protocol OptionSelectable: AnyObject {
    var selected: AnswerOption? { get }
    var openAnswer: String { get }

    func select(_ option: AnswerOption)
    func updateOpenAnswer(_ text: String)
}

public extension OptionSelectable {
    var hasAnswer: Bool {
        selected != nil || !openAnswer.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
}
