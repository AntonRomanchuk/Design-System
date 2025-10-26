//
//  Products.swift
//  Components
//

import Tokens
import SwiftUI

public struct Products {
    public func productCard(configuration: ProductCardConfiguration) -> some View {
        ProductCard(configuration: configuration)
    }
}

// MARK: - Configurations

public extension Products {
    struct ProductCardConfiguration: Equatable {
        let image: ImageToken
        let title: String
        let action: () -> Void

        public init(
            image: ImageToken,
            title: String,
            action: @escaping () -> Void
        ) {
            self.image = image
            self.title = title
            self.action = action
        }

        public static func == (lhs: Self, rhs: Self) -> Bool {
            lhs.title == rhs.title &&
            lhs.image == rhs.image
        }
    }
}
