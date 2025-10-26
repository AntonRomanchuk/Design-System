//
//  ComponentsView.swift
//  DesignSystemDemo
//

import SwiftUI
import Components
import Tokens

struct ComponentsView: View {
    @Environment(\.components) var components
    @Environment(\.tokens) var tokens

    var body: some View {
        List {
            buttons
            images
            texts
            products
        }
    }
}

private extension ComponentsView {
    var buttons: some View {
        Section("Buttons") {
            components.buttons.primary(configuration: .init(
                title: "Primary Button",
                action: { print("Primary button tapped") }
            ))
        }
    }

    var images: some View {
        Section("Images") {
            VStack(spacing: 32) {
                VStack {
                    Text("Logo")
                    components.images.logo(configuration: .init(
                        token: tokens.images.logo
                    ))
                }

                VStack {
                    Text("Illustration")
                    components.images.illustration(configuration: .init(
                        token: tokens.images.summit,
                        size: .init(width: 120, height: 120)
                    ))
                }
            }
        }
    }

    var texts: some View {
        Section("Texts") {
            components.texts.default(configuration: .init(
                text: "Defaul text",
                fontToken: tokens.fonts.body
            ))
        }
    }

    var products: some View {
        Section("Products") {
            components.products.productCard(configuration: .init(
                image: tokens.images.logo,
                title: "Product Card",
                action: { print("Add to cart button tapped")}
            ))
        }
    }
}
