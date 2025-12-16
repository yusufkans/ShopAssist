//
//  AnswerOption.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 24.04.2025.
//

import SwiftUI

// MARK: - Domain Layer
/// Immutable value object that represents a selectable answer.
public struct AnswerOption: Identifiable, Hashable, Decodable {
    public let id: UUID
    public let title: String

    public init(_ title: String, id: UUID = UUID()) {
        self.id    = id
        self.title = title
    }

    // CodingKeys allow decoding arrays of strings directly into options
    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let title = try container.decode(String.self)
        self.init(title)
    }
}
