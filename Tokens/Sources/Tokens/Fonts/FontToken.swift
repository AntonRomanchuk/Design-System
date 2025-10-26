//
//  FontToken.swift
//  Tokens
//

import SwiftUI

public struct FontToken: Equatable {
    private let size: Size
    private let weight: Weight

    init(size: Size, weight: Weight) {
        self.size = size
        self.weight = weight
    }
}

public extension FontToken {
    enum Size: Equatable {
        case small
        case regular
        case large

        var pointSize: CGFloat {
            switch self {
            case .small: return 12
            case .regular: return 16
            case .large: return 24
            }
        }
    }

    enum Weight: Equatable {
        case light
        case normal
        case bold

        var fontWeight: Font.Weight {
            switch self {
            case .light: return .light
            case .normal: return .regular
            case .bold: return .bold
            }
        }
    }
}


public extension FontToken {
    var font: Font {
        .system(size: size.pointSize, weight: weight.fontWeight)
    }
}
