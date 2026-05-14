//
//  ContentView.swift
//  Radio
//
//  Created by Angelos Staboulis on 14/5/26.
//

import SwiftUI

struct ContentView: View {
    @State private var reelRotation: Double = 0
    @State private var bobbing: Bool = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.9)
                .ignoresSafeArea()

            VStack {
                CassetteView(reelRotation: reelRotation)
                    .offset(y: bobbing ? -6 : 6)
                    .animation(
                        .easeInOut(duration: 0.8)
                            .repeatForever(autoreverses: true),
                        value: bobbing
                    )
            }
        }
        .onAppear {
            withAnimation(
                .linear(duration: 1.2)
                    .repeatForever(autoreverses: false)
            ) {
                reelRotation = 360
            }

            bobbing = true
        }
    }
}

#Preview {
    ContentView()
}
