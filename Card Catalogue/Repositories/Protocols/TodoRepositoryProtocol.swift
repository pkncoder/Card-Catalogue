//
//  TodoRepositoryProtocol.swift
//  Card Catalogue
//
//  Created by Kia Preston on 5/18/26.
//

import Foundation

protocol TodoRepositoryProtocol {

    // Fetching
    func fetchAllTodos() throws -> [TodoItem]
    func fetchTodos(
        in category: TodoCategory?
    ) throws -> [TodoItem]

    // Creation
    func createTodo(
        title: String,
        notes: String,
        priority: TodoPriority,
        dueDate: Date?,
        category: TodoCategory?
    ) throws -> TodoItem

    // Updating
    func updateTodo(_ todo: TodoItem) throws
    func toggleCompletion(
        for todo: TodoItem
    ) throws

    // Deletion
    func deleteTodo(_ todo: TodoItem) throws
}
