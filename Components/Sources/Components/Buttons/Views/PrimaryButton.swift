//
//  PrimaryButton.swift
//  Components
//

import SwiftUI
import Tokens

struct PrimaryButton: View {
    @Environment(\.components) private var components
    @Environment(\.tokens) private var tokens

    let configuration: Buttons.PrimaryConfiguration

    var body: some View {
        Button {
            configuration.action()
        } label: {
            components.texts.default(configuration: .init(
                text: configuration.title,
                fontToken: tokens.fonts.body
            ))
        }
        .padding()
        .background(tokens.colors.primary.color)
        .foregroundStyle(tokens.colors.text.color)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
