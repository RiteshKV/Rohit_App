//
//  HomeScreen.swift
//  DoseMate
//
//  Created by Rohit Makwana on 14/12/25.
//  Copyright © 2025 DoseMate. All rights reserved.
//

import SwiftUI

struct HomeScreen: View {
    
    @EnvironmentObject private var appRouter: AppRouter
    
    var body: some View {
        Text("Welcome to DoseMate!")
            .font(.largeTitle)
            .padding()
    }
}
