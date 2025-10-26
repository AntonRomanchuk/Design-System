//
//  Tokens.swift
//  Tokens
//

import SwiftUI

public struct Tokens {
    public let fonts: FontsProtocol = Fonts()
    public let images: ImagesProtocol = Images()
    public let colors: ColorsProtocol = Colors()

    public static let shared = Tokens()
}
