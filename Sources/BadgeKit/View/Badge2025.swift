//
//  SwiftUIView.swift
//  BadgeKit
//
//  Created by Matthew Gallagher on 18/04/2026.
//

import SwiftUI

public protocol ResizableBadge: View {}

public struct Badge2025: View {
    let model: BadgeModel

    public init(model: BadgeModel) {
        BadgeKit.registerFonts()
        self.model = model
    }

    public var body: some View {
        ZStack {
            if model.state.isMask {
                Color.white
            } else {
                Color("Background25", bundle: .module)
            }

            if model.state.isFront {
                VStack {
                    TopBackground()
                        .fill(model.state == .front ? .black : .clear)
                        .frame(height: 502)
                        .overlay {
                            switch model.state {
                            case .front:
                                Image(model.roles.main.planet)
                                    .resizable()
                                    .aspectRatio(contentMode: .fit)
                                    .frame(height: 250)
                            case .frontMask:
                                Color.black
                                    .mask {
                                        Image(model.roles.main.planet)
                                            .resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(height: 250)
                                    }
                            default:
                                Color.clear
                            }
                        }

                    Spacer()
                }
            }

            VStack {
                Rectangle()
                    .fill(.clear)
                    .overlay(alignment: .top) {
                        if model.state.isFront {
                            front
                        } else {
                            back
                        }
                    }
                    .padding(40)
            }
        }
        .frame(width: 1080, height: 1712)
    }

    private var front: some View {
        ZStack(alignment: .topLeading) {
            Color.clear

            if model.state == .front {
                Image(.comet)
                    .rotationEffect(.degrees(-134), anchor: .trailing)
                    .offset(x: 700, y: 20)

                Image(.comet)
                    .rotationEffect(.degrees(60), anchor: .trailing)
                    .offset(x: 60, y: 60)

                Image(.star)
                    .offset(x: 300, y: 10)
            }

            VStack(spacing: 0) {
                VStack {
                    Spacer()

                    VStack {
                        Text(model.firstName)
                            .font(.custom("SpaceMono-Bold", size: 200))
                            .lineLimit(1)
                            .minimumScaleFactor(0.001)
                            .foregroundStyle(model.state.isMask ? .black : model.roles.main.color)

                        ViewThatFits {
                            Text(model.lastName)
                                .font(.custom("SpaceMono-Bold", size: 120))
                                .lineLimit(1)
                                .minimumScaleFactor(0.001)

                            Text(model.lastName)
                                .font(.custom("SpaceMono-Bold", size: 80))
                                .lineLimit(1)
                                .minimumScaleFactor(0.001)
                        }
                        .foregroundStyle(model.state.isMask ? .clear : .white)
                        .offset(y: -50)
                    }
                    .offset(y: 200)

                    Spacer()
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

                    if let emoji = model.emoji {
                        badge(text: Text(emoji), color: BadgeModel.Role.attendee.color)
                    }
                }
                .padding(.bottom, 180)
            }
            .frame(maxWidth: .infinity)
        }
        .overlay(alignment: .bottom) {
            HStack {
                if let company = model.company {
                    Text(company)
                        .font(.custom("SpaceMono-Medium", size: 40))
                        .foregroundStyle(model.state.isMask ? .clear : .white)
                        .padding(30)
                }

                if model.company != nil, model.pronoun != nil {
                    Spacer()
                }

                if let pronoun = model.pronoun {
                    Text(pronoun)
                        .font(.custom("SpaceMono-Medium", size: 40))
                        .foregroundStyle(model.state.isMask ? .clear : .white)
                        .padding(30)
                }
            }
            .padding(.bottom, 20)
        }
    }

    private var back: some View {
        VStack(spacing: 0) {
            Image(model.state.isMask ? .appClipGlow : .appClip)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 600)
                .padding(.top, 200)

            Spacer()

            sponsors
                .frame(maxWidth: .infinity)
                .padding(.bottom, 60)
                .opacity(model.state.isMask ? 0 : 1)

            Spacer()
        }
        .overlay(alignment: .bottomLeading) {
            if model.state == .back {
                Image(.swiftLeedsWhite)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 55)
                    .padding(.bottom, 40)
                    .padding(.leading, 40)
            }

        }
        .overlay(alignment: .bottomTrailing) {
            if model.state == .back {
                Text("2025")
                    .font(.custom("SpaceMono-Medium", size: 45))
                    .foregroundStyle(.white)
                    .padding(.bottom, 40)
                    .padding(.trailing, 40)
            }
        }
    }

    private var sponsors: some View {
        HStack(spacing: 60) {
            VStack(spacing: 60) {
                Image(.revenueCatLight)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 80)
                    .offset(y: 10)

                Image(.monzoLight)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 45)
            }

            VStack(spacing: 40) {
                Image(.codemagicLight)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 75)

                Image(.runwayLight)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(height: 70)
                    .offset(y: 30)
            }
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

    // MARK: - TopBackground
    struct TopBackground: Shape {
        func path(in rect: CGRect) -> Path {
            var path = Path()
            path.move(to: CGPoint(x: rect.minX, y: rect.minY))
            path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
            path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
            return path
        }
    }
}

private extension BadgeModel.Role {
    var color: Color {
        switch self {
        case .attendee: Color("Attendee25", bundle: .module)
        case .bursary: .mint
        case .dropInHost: Color("Host25", bundle: .module)
        case .speaker: Color("Speaker25", bundle: .module)
        case .sponsor: Color("Sponsor25", bundle: .module)
        case .staff: Color("Staff25", bundle: .module)
        case .talkshow: Color("Host25", bundle: .module)
        case .talkshowHost: Color("Host25", bundle: .module)
        }
    }

    var planet: ImageResource {
        switch self {
        case .attendee: .planetEarth
        case .bursary: .planetEarth
        case .dropInHost: .planetUranus
        case .speaker: .planetSaturn
        case .sponsor: .planetMoon
        case .staff: .planetMars
        case .talkshow: .planetEarth
        case .talkshowHost: .planetUranus
        }
    }
}

public extension Badge2025 {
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
    Badge2025(model: .init(firstName: "Matthew", lastName: "Gallagher", company: "MONY Group", pronoun: "He/Him", emoji: "🐵", roles: [.staff, .talkshow], state: .front))
}
