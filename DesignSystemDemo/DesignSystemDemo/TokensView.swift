//
//  TokensView.swift
//  DesignSystemDemo
//

import SwiftUI
import Tokens

struct TokensView: View {
    @Environment(\.tokens) var tokens

    var body: some View {
        List {
            colors
            images
            fonts
        }
    }
}

private extension TokensView {
    var colors: some View {
        Section("Colors") {
            HStack {
                VStack {
                    Circle()
                        .fill(tokens.colors.primary.color)
                    Text("Primary")
                }
                Spacer()
                VStack {
                    Circle()
                        .fill(tokens.colors.background.color)
                    Text("Background")
                }
                Spacer()
                VStack {
                    Circle()
                        .fill(tokens.colors.text.color)
                    Text("Text")
                }
            }
            .frame(height: 80)
        }
    }

    var images: some View {
        Section("Images") {
            HStack {
                VStack {
                    tokens.images.logo.image
                        .aspectRatio(contentMode: .fit)
                    Text("Logo")
                }
                Spacer()
                VStack {
                    tokens.images.summit.image
                        .aspectRatio(contentMode: .fit)
                    Text("Summit")
                }
            }
        }
    }

    var fonts: some View {
        Section("Fonts") {
            HStack {
                Text("Title")
                    .font(tokens.fonts.title.font)
                Spacer()
                Text("Body")
                    .font(tokens.fonts.body.font)
                Spacer()
                Text("Caption")
                    .font(tokens.fonts.caption.font)
            }
        }
    }
}
