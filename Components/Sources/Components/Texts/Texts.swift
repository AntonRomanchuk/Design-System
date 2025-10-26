//
//  Text.swift
//  Components
//

import Tokens
import SwiftUI

public struct Texts {
    public func `default`(configuration: TextConfiguration) -> some View {
        DefaultText(configuration: configuration)
    }
}

// MARK: - Configurations

public extension Texts {
    struct TextConfiguration: Equatable {
        let text: String
        let fontToken: FontToken

        public init(
            text: String,
            fontToken: FontToken
        ) {
            self.text = text
            self.fontToken = fontToken
        }
    }
}
