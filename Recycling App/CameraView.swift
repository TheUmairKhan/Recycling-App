//
//  CameraView.swift
//  Recycling App
//
//  Created by Umair Khan on 12/11/25.
//

import SwiftUI

struct CameraView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var cameraManager = CameraManager()
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            CameraPreview(cameraManager: cameraManager)
                .ignoresSafeArea()
            Button {
                dismiss()
            } label: {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 32))
                    .foregroundColor(.white)
                    .padding()
            }
        }
        .onAppear {
            // Wait for session to be configured before starting
            if cameraManager.isConfigured {
                cameraManager.startSession()
            }
        }
        .onChange(of: cameraManager.isConfigured) { _, isConfigured in
            if isConfigured {
                cameraManager.startSession()
            }
        }
        .onDisappear {
            cameraManager.stopSession()
        }
    }
}
