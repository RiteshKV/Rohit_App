//
//  SplashView.swift
//  DoseMate
//
//  Created by Rohit Makwana on 09/12/25.
//  Copyright © 2025 DoseMate. All rights reserved.
//

import SwiftUI

struct SplashView: View {
    
    @State private var scale: CGFloat = 0.8
    @State private var opacity: Double = 0.5
    @EnvironmentObject private var appStateManager: AppStateManager

    var body: some View {
        ZStack {
            
            AppColor.primary
                .edgesIgnoringSafeArea(.all)
            
            VStack {
                Image(systemName: "d.circle")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100, height: 100)
                    .foregroundColor(.white)
                
                Text("DoseMate")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            }
            .scaleEffect(scale)
            .opacity(opacity)
            .onAppear {
                withAnimation(.easeIn(duration: 1.0)) {
                    self.scale = 10.0
                    self.opacity = 10.0
                } completion: {
                    appStateManager.setState(.home)
                }
            }
        }
    }
}
