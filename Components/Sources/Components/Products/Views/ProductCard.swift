//
//  ProductCard.swift
//  Components
//

import SwiftUI
import Tokens

struct ProductCard: View {
    @Environment(\.components) private var components
    @Environment(\.tokens) private var tokens

    let configuration: Products.ProductCardConfiguration

    var body: some View {
        VStack {
            image
            title
            addToCartButton
        }
        .padding()
        .background(.clear, in: .rect(cornerRadius: 12))
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .stroke(tokens.colors.primary.color, lineWidth: 1)
        }
    }
}

private extension ProductCard {
    var image: some View {
        components.images.illustration(configuration: .init(
            token: configuration.image,
            size: .init(width: 120, height: 120))
        )
    }

    var title: some View {
        components.texts.default(configuration: .init(
            text: configuration.title,
            fontToken: tokens.fonts.body
        ))
    }

    var addToCartButton: some View {
        components.buttons.primary(configuration: .init(
            title: "Add To Cart",
            action: configuration.action
        ))
    }
}
