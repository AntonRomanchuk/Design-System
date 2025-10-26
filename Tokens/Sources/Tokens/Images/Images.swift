//
//  Images.swift
//  Tokens
//

import SwiftUI

public protocol ImagesProtocol {
    var logo: ImageToken { get }
    var summit: ImageToken { get }
}

public struct Images: ImagesProtocol {
    public let logo = ImageToken(imageResource: .logo)
    public let summit = ImageToken(imageResource: .summit)
}
