//
//  TodoRepository.swift
//  Card Catalogue
//
//  Created by Kia Preston on 5/18/26.
//

import Foundation
import SwiftData

final class TodoRepository: TodoRepositoryProtocol {

    private let modelContext: ModelContext

    // Init
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    // Fetch every todo
    func fetchAllTodos() throws -> [TodoItem] {

        // Sort by creation date
        let descriptor = FetchDescriptor<TodoItem>(
            sortBy: [
                SortDescriptor(\.createdAt, order: .reverse)
            ]
        )

        return try modelContext.fetch(descriptor)
    }

    // Fetch todos inside of a category
    func fetchTodos(
        in category: TodoCategory?
    ) throws -> [TodoItem] {

        let descriptor: FetchDescriptor<TodoItem>

        // Check category exists
        if let category {
            
            // Check category id matching
            let categoryID = category.id
            descriptor = FetchDescriptor(
                predicate: #Predicate<TodoItem> {
                    $0.category?.id == categoryID
                },
                sortBy: [
                    SortDescriptor(\.createdAt, order: .reverse)
                ]
            )

        } else {

            // Sort by creation date if the category deos not exist
            descriptor = FetchDescriptor(
                sortBy: [
                    SortDescriptor(\.createdAt, order: .reverse)
                ]
            )
        }

        // Send the fetch and return the result
        return try modelContext.fetch(descriptor)
    }

    // Todo creation
    func createTodo(
        title: String,
        notes: String = "",
        priority: TodoPriority = .medium, // Default priority TODO: change priority system
        dueDate: Date? = nil, // Default no dueDate
        category: TodoCategory? = nil // Default no category
    ) throws -> TodoItem {

        // Create the new toodo
        let todo = TodoItem(
            title: title,
            notes: notes,
            dueDate: dueDate,
            priority: priority,
            category: category
        )

        // Insert & save
        modelContext.insert(todo)
        try save()

        // Return the new todo
        return todo
    }

    // Update a givin todo
    func updateTodo(
        _ todo: TodoItem
    ) throws {

        // Set the new updated date & re-save the todo
        todo.updatedAt = .now
        try save()
    }

    // Togle the competion
    func toggleCompletion(
        for todo: TodoItem
    ) throws {

        // Toggle the new isCompletion and the updated time
        todo.isCompleted.toggle()
        todo.updatedAt = .now

        try save()
    }

    // Delete a givin todo
    func deleteTodo(
        _ todo: TodoItem
    ) throws {

        // Delete & save
        modelContext.delete(todo)
        try save()
    }

    // Try to save model context
    private func save() throws {

        try modelContext.save()
    }
}
