//
//  ScrewView.swift
//  Radio
//
//  Created by Angelos Staboulis on 14/5/26.
//

import SwiftUI

struct ScrewView: View {
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.black.opacity(0.8))
                .frame(width: 10, height: 10)

            Rectangle()
                .fill(Color.gray.opacity(0.8))
                .frame(width: 8, height: 2)
        }
    }
}
