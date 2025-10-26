//
//  IllustrationView.swift
//  Components
//

import SwiftUI

struct IllustrationView: View {
    let configuration: Images.IllustrationConfiguration

    var body: some View {
        configuration.token.image
            .frame(width: configuration.size.width,
                   height: configuration.size.height)
    }
}
