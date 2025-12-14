//
//  AppState.swift
//  DoseMate
//
//  Created by Rohit Makwana on 09/12/25.
//  Copyright © 2025 DoseMate. All rights reserved.
//

import Foundation

enum AppState: Int, Hashable {
    case splash = 0
    case home
}

final class AppStateManager: ObservableObject {

    @Published private(set) var appState: AppState = .splash

    // Controlled mutation
    func setState(_ state: AppState) {
        appState = state
    }
}
