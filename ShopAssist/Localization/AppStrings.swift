//
//  AppStrings.swift
//  ShopAssist
//
//  Created by Yusufkan Sürmelioğlu on 25.04.2025.
//

import Foundation

/// A lightweight, type‑safe wrapper around `NSLocalizedString` that obeys
/// SOLID & DRY by centralising keys and comments in one enum.
public protocol LocalizableKey {
    /// Raw key stored in  `Localizable.strings`  files.
    var key: String { get }
    /// Human‑readable context for translators.
    var comment: String { get }
}

public extension LocalizableKey {
    /// Localised string for current locale.
    var localized: String { NSLocalizedString(key, comment: comment) }
}

public enum AppStrings: String, LocalizableKey {
    case appName = "app_name"
    case homePageHeadTitle = "home_page_head_title"
    
    public var key: String { rawValue }
    public var comment: String {
        switch self {
        case .appName: return "Name of the application"
        case .homePageHeadTitle: return "Title for homepage"
        default: return ""
        }
    }
}
