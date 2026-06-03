//
//  UserBadgeView.swift
//  BadgeKit
//
//  Created by Matthew Gallagher on 18/04/2026.
//

import SwiftUI

public struct SimpleBadge: View {
    let model: BadgeModel

    public init(model: BadgeModel) {
        self.model = model
    }

    public var body: some View {
        VStack(alignment: .leading) {
            Rectangle()
                .fill(model.roles.main.color)
                .frame(height: 100)

            VStack(alignment: .leading) {
                Text(model.firstName)
                    .font(Font.system(size: 200, weight: .black, design: .rounded))
                    .foregroundStyle(model.roles.main.color)

                Text(model.lastName)
                    .font(Font.system(size: 140, design: .rounded))
                    .foregroundStyle(Color("Text25", bundle: .module))

                Spacer()

                if let company = model.company {
                    Text(company)
                        .font(Font.system(size: 80, weight: .light, design: .rounded))
                        .foregroundStyle(Color("Text25", bundle: .module))
                }
            }
            .padding(50)

            Rectangle()
                .fill(model.roles.main.color)
                .frame(height: 100)
        }
        .background {
            Rectangle()
                .stroke(.red)
        }
        .frame(width: 1080, height: 1712)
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
}

#Preview(traits: .sizeThatFitsLayout) {
    SimpleBadge(model: .init(firstName: "Matthew", lastName: "Gallagher", company: "MONY Group", roles: [.staff]))
        .padding()
}
