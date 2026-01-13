//
//  RootView.swift
//  DoseMate
//
//  Created by Rohit Makwana on 14/12/25.
//  Copyright © 2025 DoseMate. All rights reserved.
//

import SwiftUI
import SwiftData

struct RootView: View {
    
    @State private var modelContainer: ModelContainer?

    var body: some View {
        Group {
            if let container = modelContainer {
                ContentView()
                    .modelContainer(container)
            } else {
                AppColor.primary
                    .ignoresSafeArea()
            }
        }
        .task(priority: .background) {
            modelContainer = createContainer()
        }
    }

    private func createContainer() -> ModelContainer {
        let schema = Schema([Item.self])
        let config = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false
        )
        return try! ModelContainer(
            for: schema,
            configurations: [config]
        )
    }
}
