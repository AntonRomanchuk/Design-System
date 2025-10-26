//
//  Colors.swift
//  Tokens
//

import SwiftUI

public protocol ColorsProtocol {
    var primary: ColorToken { get }
    var background: ColorToken { get }
    var text: ColorToken { get }
}

public struct Colors: ColorsProtocol {
    public let primary = ColorToken(colorResource: .primary)
    public let background = ColorToken(colorResource: .background)
    public let text = ColorToken(colorResource: .text)
}
