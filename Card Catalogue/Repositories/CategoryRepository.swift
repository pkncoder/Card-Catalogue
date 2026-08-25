//
//  CategoryRepository.swift
//  Card Catalogue
//
//  Created by Kia Preston on 5/18/26.
//

import Foundation
import SwiftData

final class CategoryRepository: CategoryRepositoryProtocol {

    // MARK: - Properties

    private let modelContext: ModelContext

    // Init
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    // Fetching root/head categories
    func fetchRootCategories() throws -> [TodoCategory] {

        // Sort by no parent
        let descriptor = FetchDescriptor<TodoCategory>(
            predicate: #Predicate<TodoCategory> {
                $0.parent == nil
            },
            sortBy: [
                SortDescriptor(\.name)
            ]
        )

        return try modelContext.fetch(descriptor)
    }

    // Fetching all categories
    func fetchAllCategories() throws -> [TodoCategory] {

        // Sort by name
        let descriptor = FetchDescriptor<TodoCategory>(
            sortBy: [
                SortDescriptor(\.name)
            ]
        )

        return try modelContext.fetch(descriptor)
    }

    // Creating a new category
    func createCategory(
        name: String,
        parent: TodoCategory? = nil
    ) throws -> TodoCategory {

        // Create the new category
        let category = TodoCategory(
            name: name,
            parent: parent
        )

        // Insert and save the category
        modelContext.insert(category)
        try save()

        // Return the new created category
        return category
    }

    // Updating a category
    func updateCategory(
        _ category: TodoCategory
    ) throws {

        try save()
    }

    // Deletion
    func deleteCategory(
        _ category: TodoCategory
    ) throws {

        modelContext.delete(category)

        try save()
    }

    // Saving the model context
    private func save() throws {

        try modelContext.save()
    }
}
