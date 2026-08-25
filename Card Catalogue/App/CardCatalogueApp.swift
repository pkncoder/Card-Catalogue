//
//  CardCatalogueApp.swift
//  Card Catalogue
//
//  Created by Kia Preston on 5/18/26.
//

import SwiftUI
import SwiftData

@main
struct CardCatalogueApp: App {

    // App state enviorment sharing
    private let container = AppContainer()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(container) // Set the container as an enviorment variable
        }
        .modelContainer(container.persistence.sharedModelContainer) // Use the context from the container
    }
}
