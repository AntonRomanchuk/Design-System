//
//  ImageToken.swift
//  Tokens
//

import SwiftUI

public struct ImageToken {
    public let image: Image

    init(imageResource: ImageResource) {
        self.image = Image(imageResource).resizable()
    }
}

extension ImageToken: Equatable {}
