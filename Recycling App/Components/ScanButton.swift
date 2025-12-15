//
//  ScanButton.swift
//  Recycling App
//
//  Created by Umair Khan on 12/11/25.
//

import SwiftUI

struct ScanButton: View {
    var size: CGFloat = 80
    var color: Color = .green
    var icon: String = "camera.fill"
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(color)
                    .frame(width: size, height: size)
                    .shadow(color: .black.opacity(0.2),
                            radius: 8, x: 0, y: 4)

                Image(systemName: icon)
                    .foregroundColor(.white)
                    .font(.system(size: size * 0.35,
                                  weight: .bold))
            }
        }
        .buttonStyle(.plain)
    }
}
