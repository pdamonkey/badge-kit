//
//  Role.swift
//  BadgeKit
//
//  Created by Matthew Gallagher on 18/04/2026.
//

import SwiftUI

public extension BadgeModel {
    enum Role: Int {
        case staff
        case talkshowHost
        case dropInHost
        case speaker
        case sponsor
        case attendee
        case talkshow
        case bursary

        var displayOrder: Int {
            switch self {
            case .attendee: 5
            case .bursary: 7
            case .dropInHost: 4
            case .speaker: 2
            case .sponsor: 3
            case .staff: 0
            case .talkshow: 6
            case .talkshowHost: 1
            }
        }

        var image: Image {
            let systemName = switch self {
            case .attendee: "swift"
            case .bursary: "star"
            case .dropInHost: "person.2.fill"
            case .speaker: "ellipsis.bubble"
            case .sponsor: "hand.wave"
            case .staff: "star.fill"
            case .talkshow: "mic"
            case .talkshowHost: "mic.fill"
            }

            return Image(systemName: systemName)
        }
    }
}

public extension [BadgeModel.Role] {
    var sorted: [BadgeModel.Role] {
        sorted(by: { $0.rawValue < $1.rawValue})
    }

    var main: BadgeModel.Role {
        return sorted.first ?? .attendee
    }
}
