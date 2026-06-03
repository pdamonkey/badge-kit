//
//  BadgeModel.swift
//  BadgeKit
//
//  Created by Matthew Gallagher on 18/04/2026.
//

import Foundation

public struct BadgeModel {
    let firstName: String
    let lastName: String
    let company: String?
    let jobTitle: String?
    let pronoun: String?
    let emoji: String?
    let roles: [Role]
    let socialMedia: [SocialMedia]
    let state: State

    public init(firstName: String, lastName: String, company: String? = nil, jobTitle: String? = nil, pronoun: String? = nil, emoji: String? = nil, socialMedia: [SocialMedia] = [], roles: [Role] = [], state: State = .front) {
        self.firstName = firstName
        self.lastName = lastName
        self.company = company
        self.jobTitle = jobTitle
        self.pronoun = pronoun
        self.emoji = emoji
        self.socialMedia = socialMedia
        self.state = state

        if roles.contains(.attendee) == false {
            self.roles = [.attendee] + roles
        } else {
            self.roles = roles
        }
    }

    public enum State {
        case front
        case frontMask
        case back
        case backMask

        var isFront: Bool {
            switch self {
            case .front, .frontMask: true
            case .back, .backMask: false
            }
        }

        var isBack: Bool {
            switch self {
            case .front, .frontMask: false
            case .back, .backMask: true
            }
        }

        var isMask: Bool {
            switch self {
            case .front, .back: false
            case .frontMask, .backMask: true
            }
        }
    }
}
