//
//  ContentView.swift
//  DesignSystemDemo
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                NavigationLink("Tokens", destination: TokensView())
                NavigationLink("Components", destination: ComponentsView())
            }
            .navigationTitle("Design System")
        }
    }
}

#Preview {
    ContentView()
}
