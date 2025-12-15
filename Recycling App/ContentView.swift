//
//  ContentView.swift
//  Recycling App
//
//  Created by Umair Khan on 12/11/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var showCamera = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // TODO: Your home screen main content here
                VStack {
                    Spacer()
                    Rectangle()
                        .fill(Color(.systemGray6))
                        .frame(height: 120)
                }
                .edgesIgnoringSafeArea(.bottom)

                VStack {
                    Spacer()
                    ScanButton {
                        showCamera = true
                    }
                    .padding(.bottom, 40)
                }
            }
            .navigationTitle("Recycling Guide")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(isPresented: $showCamera) {
                CameraView()
            }
        }
    }
}

#Preview {
    ContentView()
}
