//
//  ColorToken.swift
//  Tokens
//

import SwiftUI

public struct ColorToken: Equatable {
    public let color: Color

    init(colorResource: ColorResource) {
        self.color = Color(colorResource)
    }
}
