//
//  DoseMateApp.swift
//  DoseMate
//
//  Created by Rohit Makwana on 08/12/25.
//  Copyright © 2025 DoseMate. All rights reserved.
//

import SwiftUI
import SwiftData

@main
struct DoseMateApp: App {
    @StateObject private var appStateManager = AppStateManager()
    @StateObject private var router = AppRouter()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(appStateManager)
                .environmentObject(router)
        }
    }
}
