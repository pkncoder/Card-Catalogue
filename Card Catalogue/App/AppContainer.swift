//
//  AppContainer.swift
//  Card Catalogue
//
//  Created by Kia Preston on 5/18/26.
//

import Foundation
import SwiftData

@Observable
final class AppContainer {

    // Main swiftdata controller
    let persistence: PersistenceController

    // Repositories
    let todoRepository: TodoRepositoryProtocol
    let categoryRepository: CategoryRepositoryProtocol

    // Setting up the persistance controller
    @MainActor
    init(
        persistence: PersistenceController = PersistenceController()
    ) {

        // Set the peristance & extract the context
        self.persistence = persistence
        let context = persistence.sharedModelContainer.mainContext

        // Create the repositories
        // Todos
        self.todoRepository = TodoRepository(
            modelContext: context
        )

        // Categories
        self.categoryRepository = CategoryRepository(
            modelContext: context
        )
    }
}
