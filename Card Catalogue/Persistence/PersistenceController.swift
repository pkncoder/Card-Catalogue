//
//  PersistenceController.swift
//  Card Catalogue
//
//  Created by Kia Preston on 5/18/26.
//

import SwiftData

final class PersistenceController {

    // Model context for saving everything
    let sharedModelContainer: ModelContainer

    init() {

        do {
            // Models
            let schema = Schema([
                TodoItem.self,
                TodoCategory.self
            ])

            // Model context config
            let configuration = ModelConfiguration(
                schema: schema,
                isStoredInMemoryOnly: false
            )

            // Init the model container (try)
            sharedModelContainer = try ModelContainer(
                for: schema,
                configurations: [configuration]
            )

        } catch {

            fatalError("""
            Failed to initialize SwiftData container:
            \(error)
            """)
        }
    }
}
