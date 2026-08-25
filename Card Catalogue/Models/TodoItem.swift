//
//  TodoItem.swift
//  Card Catalogue
//
//  Created by Kia Preston on 5/18/26.
//

import Foundation
import SwiftData

@Model
final class TodoItem {

    // Unique id
    @Attribute(.unique)
    var id: UUID

    // Title and extra information
    var title: String
    var notes: String

    // Completion
    var isCompleted: Bool

    // Time management
    var createdAt: Date
    var updatedAt: Date

    // Optional due date
    var dueDate: Date?

    // Priority of the todo
    var priority: TodoPriority

    // Optional category
    var category: TodoCategory?

    // Setting up the attributes
    init(
        id: UUID = UUID(),
        title: String,
        notes: String = "",
        isCompleted: Bool = false,
        createdAt: Date = .now,
        updatedAt: Date = .now,
        dueDate: Date? = nil,
        priority: TodoPriority = .medium,
        category: TodoCategory? = nil
    ) {

        self.id = id

        self.title = title
        self.notes = notes

        self.isCompleted = isCompleted

        self.createdAt = createdAt
        self.updatedAt = updatedAt

        self.dueDate = dueDate

        self.priority = priority

        self.category = category
    }
}
