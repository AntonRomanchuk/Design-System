//
//  Images.swift
//  Components
//

import Tokens
import SwiftUI

public struct Images {
    public func illustration(configuration: IllustrationConfiguration) -> some View {
        IllustrationView(configuration: configuration)
    }

    public func logo(configuration: DefaultConfiguration) -> some View {
        LogoView(configuration: configuration)
    }
}

// MARK: - Configurations

public extension Images {
    struct DefaultConfiguration: Equatable {
        let token: ImageToken

        public init(
            token: ImageToken
        ) {
            self.token = token
        }
    }

    struct IllustrationConfiguration: Equatable {
        public let token: ImageToken
        public let size: Size

        public init(
            token: ImageToken,
            size: Size
        ) {
            self.token = token
            self.size = size
        }

        public struct Size: Equatable {
            public let width: CGFloat
            public let height: CGFloat

            public init(
                width: CGFloat,
                height: CGFloat
            ) {
                self.width = width
                self.height = height
            }
        }
    }
}
