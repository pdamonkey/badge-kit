//
//  BadgeView.swift
//  BadgeKit
//
//  Created by Matthew Gallagher on 18/04/2026.
//

import Foundation
import SwiftUI

public struct BadgeKit {
    @MainActor private static var areFontsLoaded = false

    @MainActor static func registerFonts() {
        guard areFontsLoaded == false else { return }

        Fonts.allCases.forEach {
            registerFont(bundle: .module, fontName: $0.rawValue, fontExtension: "ttf")
        }

        areFontsLoaded = true
    }

    fileprivate static func registerFont(bundle: Bundle, fontName: String, fontExtension: String) {
        guard let fontURL = bundle.url(forResource: fontName, withExtension: fontExtension),
            let fontDataProvider = CGDataProvider(url: fontURL as CFURL),
            let font = CGFont(fontDataProvider) else {
                fatalError("Couldn't create font from filename: \(fontName) with extension \(fontExtension)")
        }

        var error: Unmanaged<CFError>?
        CTFontManagerRegisterGraphicsFont(font, &error)
    }

    private enum Fonts: String, CaseIterable {
        case spaceMonoBold = "SpaceMono-Bold"
        case unboundedMedium = "Unbounded-Medium"
        case unboundedRegular = "Unbounded-Regular"
    }
}

struct Event {
    let id: String
    let title: String

    static let swiftLeeds26 = Event(id: "1C4DC6EB-6B0D-4F88-8024-AB791C0FD8A8", title: "SwiftLeeds 2026")
    static let kotlinLeeds26 = Event(id: "47869F70-05CC-4333-88BD-A3B29F47CA69", title: "KotlinLeeds 2026")
}
