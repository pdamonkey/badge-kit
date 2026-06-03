//
//  File.swift
//  BadgeKit
//
//  Created by Matthew Gallagher on 19/04/2026.
//

public struct SocialMedia {
    let mediaType: MediaType
    let value: String

    public init(mediaType: MediaType, value: String) {
        self.mediaType = mediaType
        self.value = value
    }

    var description: String {
        switch mediaType {
        case .linkedIn: "in/\(value)"
        case .mastodon: value
        case .x: "@\(value)"
        case .youTube: value
        }
    }

    public enum MediaType: String {
        case linkedIn
        case mastodon
        case x
        case youTube
    }
}
