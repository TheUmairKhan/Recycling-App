//
//  CameraManager.swift
//  Recycling App
//
//  Created by Umair Khan on 12/11/25.
//

import AVFoundation
import SwiftUI

class CameraManager: NSObject, ObservableObject {
    let session = AVCaptureSession()
    @Published var isConfigured = false
    
    override init() {
        super.init()
        configureSession()
    }
    
    private func configureSession() {
        session.beginConfiguration()
        session.sessionPreset = .high
        
        guard let device = AVCaptureDevice.default(.builtInWideAngleCamera,
                                                   for: .video,
                                                   position: .back),
              let input = try? AVCaptureDeviceInput(device: device),
              session.canAddInput(input) else {
                print("⚠️ Could not create camera input")
                session.commitConfiguration()
                return
        }
        
        session.addInput(input)
        //TODO: add AVCaptureVideoDataOutput here for object detection)
        session.commitConfiguration()
        
        DispatchQueue.main.async {
            self.isConfigured = true
        }
    }
    
    func startSession() {
        guard !session.isRunning else { return }
        DispatchQueue.global(qos: .userInitiated).async {
            self.session.startRunning()
        }
    }
    
    func stopSession() {
        guard session.isRunning else { return }
        DispatchQueue.global(qos: .userInitiated).async {
            self.session.stopRunning()
        }
    }
}
