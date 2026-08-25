//
//  TodoCategory.swift
//  Card Catalogue
//
//  Created by Kia Preston on 5/18/26.
//

import Foundation
import SwiftData

@Model
final class TodoCategory {

    // Unique id
    @Attribute(.unique)
    var id: UUID

    // Title name
    var name: String
    
    // Parent & children categories
    var parent: TodoCategory?

    @Relationship(
        deleteRule: .cascade,
        inverse: \TodoCategory.parent
    )
    var children: [TodoCategory]

    // Todos included
    @Relationship(
        deleteRule: .nullify,
        inverse: \TodoItem.category
    )
    var todos: [TodoItem]

    // Setup the attributes
    init(
        id: UUID = UUID(),
        name: String,
        parent: TodoCategory? = nil
    ) {

        self.id = id

        self.name = name

        self.parent = parent

        self.children = []
        self.todos = []
    }
}
