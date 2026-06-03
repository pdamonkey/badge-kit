//
//  Badge2024.swift
//  BadgeKit
//
//  Created by Matthew Gallagher on 19/04/2026.
//

import SwiftUI

public struct Badge2024: View {
    let model: BadgeModel

    public init(model: BadgeModel) {
        BadgeKit.registerFonts()
        self.model = model
    }
    
    public var body: some View {
        ZStack {
            Color.white

            RoundedRectangle(cornerRadius: 30)
                .strokeBorder(model.roles.main.color, lineWidth: 10)
                .overlay(alignment: .top) {
                    if model.state.isFront {
                        front
                    } else {
                        back
                    }
                }
                .padding(40)
        }
        .frame(width: 1080, height: 1712)
    }

    private var front: some View {
        VStack(spacing: 0) {
            Lanyard(role: model.roles.main)
                .frame(width: 900, height: 550)

            Spacer()

            VStack {
                Text(model.firstName)
                    .font(.custom("Unbounded-Medium", size: 200))
                    .lineLimit(1)
                    .minimumScaleFactor(0.001)
                    .foregroundStyle(model.roles.main.color)

                Text(model.lastName)
                    .font(.custom("Unbounded-Regular", size: 80))
                    .lineLimit(1)
                    .minimumScaleFactor(0.001)
                    .foregroundStyle(Color("Text24", bundle: .module))
            }
            .padding(50)

            Spacer()

            HStack(spacing: 15) {
                ForEach(model.roles.sorted, id: \.rawValue) { role in
                    if role == .attendee {
                        birdsBadge()
                    } else {
                        badge(role: role)
                    }
                }

                if let specialEmoji = model.emoji {
                    badge(text: Text(specialEmoji), color: BadgeModel.Role.attendee.color)
                }
            }
            .padding(.bottom, 150)
        }
        .overlay(alignment: .bottom) {
            HStack {
                if let company = model.company {
                    Text(company)
                        .font(.custom("Unbounded-Medium", size: 40))
                        .padding(30)
                        .shadow(color: .white.opacity(0.5), radius: 10)
                }

                if model.company != nil, model.pronoun != nil {
                    Spacer()
                }

                if let pronoun = model.pronoun {
                    Text(pronoun)
                        .font(.custom("Unbounded-Medium", size: 40))
                        .padding(30)
                        .shadow(color: .white.opacity(0.5), radius: 10)
                }
            }
            .foregroundStyle(model.roles.main.color)
            .padding(.bottom, 20)
        }
    }

    private var back: some View {
        VStack(spacing: 0) {
            Image(.appClip)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 600)
                .padding(.top, 120)


            Spacer()

            VStack(spacing: 80) {
                VStack(spacing: 20) {
                    ForEach(model.socialMedia, id: \.mediaType.rawValue) { social in
                        HStack(spacing: 20) {
                            Image(social.mediaType.rawValue, bundle: .module)
                                .resizable()
                                .aspectRatio(contentMode: .fit)
                                .frame(width: 50, height: 50)

                            Text(social.description)
                                .font(.system(size: 48))
                                .foregroundStyle(Color("Text24", bundle: .module))
                                .lineLimit(1)
                                .minimumScaleFactor(0.001)
                        }
                    }
                }

                sponsors
            }
            .padding(.horizontal, 50)
            .padding(.bottom, 20)

            Spacer()
        }
        .overlay(alignment: .topLeading) {
            Image(.logo)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(height: 55)
                .padding(.top, 40)

        }
        .overlay(alignment: .topTrailing) {
            Text("2024")
                .font(.custom("Unbounded-Medium", size: 40))
                .foregroundStyle(model.roles.main.color)
                .padding(.top, 40)
        }
    }

    private func birdsBadge() -> some View {
        Circle()
            .strokeBorder(model.state.isMask ? .black : BadgeModel.Role.attendee.color, lineWidth: 20)
            .frame(width: 180, height: 180)
            .overlay {
                if model.state.isMask {
                    Color.black
                        .mask {
                            Image(.birds)
                                .resizable()
                                .frame(width: 80, height: 80)
                        }
                } else {
                    Image(.birds)
                        .resizable()
                        .frame(width: 80, height: 80)
                }
            }
            .background {
                Circle()
                    .fill(model.state.isMask ? .clear : .white)
            }
    }

    private func badge(role: BadgeModel.Role) -> some View {
        Circle()
            .strokeBorder(model.state.isMask ? .black : role.color, lineWidth: 20)
            .frame(width: 180, height: 180)
            .overlay {
                role.image
                    .font(.system(size: 64))
                    .foregroundStyle(model.state.isMask ? .black : role.color)
            }
            .background {
                Circle()
                    .fill(model.state == .front ? .white : .clear)
            }
    }

    private func badge(text: Text, color: Color) -> some View {
        Circle()
            .strokeBorder(model.state.isMask ? .black : color, lineWidth: 20)
            .frame(width: 180, height: 180)
            .overlay {
                if model.state.isMask {
                    Color.black
                        .mask {
                            text
                                .font(.system(size: 80))
                        }
                } else {
                    text
                        .font(.system(size: 80))
                        .foregroundStyle(color)
                }
            }
            .background {
                Circle()
                    .fill(model.state == .front ? .white : .clear)
            }
    }

    private var sponsors: some View {
        VStack(spacing: 40) {
            HStack(spacing: 40) {
                Image(.codeMagic)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 65)

                Image(.revenueCat)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 70)
                    .offset(y: 10)
            }

            HStack(spacing: 40) {
                Image(.runwayDark)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 45)
                    .offset(y: 5)

                Image(.screenshotBot)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 70)
            }
        }
    }
}

private extension BadgeModel.Role {
    var color: Color {
        switch self {
        case .attendee: Color("Attendee24", bundle: .module)
        case .bursary: .mint
        case .dropInHost: Color("Host24", bundle: .module)
        case .speaker: Color("Speaker24", bundle: .module)
        case .sponsor: Color("Sponsor24", bundle: .module)
        case .staff: Color("Staff24", bundle: .module)
        case .talkshow: Color("Host24", bundle: .module)
        case .talkshowHost: Color("Host24", bundle: .module)
        }
    }
}

// MARK: Lanyard
struct Lanyard: View {
    let role: BadgeModel.Role

    var body: some View {
        ZStack {
            Strip(width: 95)
                .fill(role.color)
                .brightness(-0.25)

            Strip(width: 113)
                .fill(.white)
                .brightness(-0.15)
                .offset(x: 95)

            Strip(width: 92)
                .fill(role.color)
                .brightness(-0.25)
                .offset(x: 208)

            Strip(width: 95, direction: .rightToLeft)
                .fill(role.color)

            Strip(width: 113, direction: .rightToLeft)
                .fill(.white)
                .offset(x: -95)

            Strip(width: 92, direction: .rightToLeft)
                .fill(role.color)
                .offset(x: -208)
        }
    }

    struct Strip: Shape {
        let width: CGFloat
        let direction: LayoutDirection

        init(width: CGFloat, direction: LayoutDirection = .leftToRight) {
            self.width = width
            self.direction = direction
        }

        func path(in rect: CGRect) -> Path {
            Path { path in
                let angle = 60.0 * (Double.pi / 180)
                let inset = CGFloat(cos(angle)) * rect.height

                switch direction {
                case .leftToRight:
                    path.move(to: .init(x: rect.minX, y: rect.minY))
                    path.addLine(to: CGPoint(x: rect.minX + inset, y: rect.maxY))
                    path.addLine(to: CGPoint(x: rect.minX + inset + width, y: rect.maxY))
                    path.addLine(to: .init(x: rect.minX + width, y: rect.minY))
                case .rightToLeft:
                    path.move(to: .init(x: rect.maxX, y: rect.minY))
                    path.addLine(to: CGPoint(x: rect.maxX - inset, y: rect.maxY))
                    path.addLine(to: CGPoint(x: rect.maxX - inset - width, y: rect.maxY))
                    path.addLine(to: .init(x: rect.maxX - width, y: rect.minY))
                @unknown default:
                    break
                }
            }
        }
    }
}


public extension Badge2024 {
    var uiImage: UIImage? {
        let renderer = ImageRenderer(content: self)
        return renderer.uiImage
    }

    @ViewBuilder
    var sizedToFit: some View {
        return VStack {
            if let uiImage = uiImage {
                Image(uiImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            }

            EmptyView()
        }
    }
}

#Preview(traits: .sizeThatFitsLayout) {
    Badge2024(model: .init(firstName: "Matthew", lastName: "Gallagher", company: "MONY Group", pronoun: "He/Him", emoji: "🐵", socialMedia: [.init(mediaType: .linkedIn, value: "pdamonkey"), .init(mediaType: .x, value: "pdamonkey")], roles: [.staff, .talkshow], state: .front))
}
