//
//  Buttons.swift
//  Components
//

import SwiftUI

public struct Buttons {
    public func primary(configuration: PrimaryConfiguration) -> some View {
        PrimaryButton(configuration: configuration)
    }
}

// MARK: - Configurations

public extension Buttons {
    struct PrimaryConfiguration: Equatable {
        let title: String
        let action: () -> Void

        public init(
            title: String,
            action: @escaping () -> Void
        ) {
            self.title = title
            self.action = action
        }

        public static func == (lhs: Self, rhs: Self) -> Bool {
            lhs.title == rhs.title
        }
    }
}
