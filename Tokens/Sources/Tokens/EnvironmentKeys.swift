//
//  EnvironmentKeys.swift
//  Tokens
//

import SwiftUI

public extension EnvironmentValues {
    var tokens: Tokens {
        Tokens.shared
    }
}
