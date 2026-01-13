//
//  ContentView.swift
//  DoseMate
//
//  Created by Rohit Makwana on 08/12/25.
//  Copyright © 2025 DoseMate. All rights reserved.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @EnvironmentObject private var appStateManager: AppStateManager
    
    var body: some View {
        ZStack {
            switch appStateManager.appState {
            case .splash:
                SplashView()
            case .home:
                HomeScreen()
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
