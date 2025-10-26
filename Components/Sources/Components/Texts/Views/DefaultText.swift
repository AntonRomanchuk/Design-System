//
//  ProductCard.swift
//  Components
//

import Tokens
import SwiftUI

struct DefaultText: View {
    @Environment(\.tokens) var tokens

    let configuration: Texts.TextConfiguration

    var body: some View {
        Text(configuration.text)
            .font(configuration.fontToken.font)
            .foregroundStyle(tokens.colors.text.color)
    }
}
