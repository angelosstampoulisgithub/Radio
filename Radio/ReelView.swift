//
//  ReelView.swift
//  Radio
//
//  Created by Angelos Staboulis on 14/5/26.
//

import SwiftUI

struct ReelView: View {
    let rotation: Double

    var body: some View {
        ZStack {
            Circle()
                .fill(
                    RadialGradient(
                        colors: [Color.black.opacity(0.9), Color.gray],
                        center: .center,
                        startRadius: 0,
                        endRadius: 40
                    )
                )
                .frame(width: 60, height: 60)

            Circle()
                .stroke(Color.white.opacity(0.7), lineWidth: 2)
                .frame(width: 54, height: 54)

            ForEach(0..<6) { i in
                Capsule()
                    .fill(Color.white.opacity(0.9))
                    .frame(width: 6, height: 14)
                    .offset(y: -18)
                    .rotationEffect(.degrees(Double(i) / 6.0 * 360))
            }

            Circle()
                .fill(Color.black)
                .frame(width: 10, height: 10)
        }
        .rotationEffect(.degrees(rotation))
    }
}
