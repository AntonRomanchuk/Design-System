//
//  LogoView.swift
//  Components
//

import SwiftUI

struct LogoView: View {
    let configuration: Images.DefaultConfiguration

    var body: some View {
        configuration.token.image
            .frame(width: 93,
                   height: 70)
    }
}
