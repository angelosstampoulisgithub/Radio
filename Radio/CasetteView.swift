//
//  CasetteView.swift
//  Radio
//
//  Created by Angelos Staboulis on 14/5/26.
//

import SwiftUI

struct CassetteView: View {
    let reelRotation: Double

    var body: some View {
        ZStack {

            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [
                            Color.gray.opacity(0.95),
                            Color.gray.opacity(0.6)
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 260, height: 160)
                .shadow(color: .black.opacity(0.6), radius: 12, x: 0, y: 10)

            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .stroke(Color.black.opacity(0.4), lineWidth: 2)
                .frame(width: 230, height: 110)

            RoundedRectangle(cornerRadius: 6, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [Color.white, Color.yellow.opacity(0.9)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: 210, height: 50)
                .overlay(
                    VStack(spacing: 4) {
                        HStack {
                            Text("MIX TAPE")
                                .font(.system(size: 16, weight: .black, design: .rounded))
                                .kerning(2)
                            Spacer()
                            Text("A")
                                .font(.system(size: 14, weight: .bold))
                        }
                        .foregroundColor(.black)

                        Rectangle()
                            .fill(Color.black.opacity(0.3))
                            .frame(height: 1)
                    }
                    .padding(.horizontal, 12)
                )
                .offset(y: -20)

            HStack(spacing: 80) {
                ReelView(rotation: reelRotation)
                ReelView(rotation: -reelRotation)
            }
            .offset(y: 18)

            VStack {
                Spacer()
                HStack(spacing: 40) {
                    ScrewView()
                    ScrewView()
                    ScrewView()
                    ScrewView()
                }
                .padding(.bottom, 10)
            }
            .frame(width: 260, height: 160)
        }
    }
}
