//
//  Fonts.swift
//  Tokens
//

import SwiftUI

public protocol FontsProtocol {
    var title: FontToken { get }
    var body: FontToken { get }
    var caption: FontToken { get }
}

public struct Fonts: FontsProtocol {
    public let title = FontToken(size: .large, weight: .bold)
    public let body = FontToken(size: .regular, weight: .normal)
    public let caption = FontToken(size: .small, weight: .light)
}
