//
//  RootView.swift
//  Card Catalogue
//
//  Created by Kia Preston on 5/18/26.
//

import SwiftUI
import SwiftData

struct RootView: View {

    // App container w/ shared classes
    @Environment(AppContainer.self) private var container

    // Save the todos as a state variable so they update the view
    @State private var todos: [TodoItem] = []

    var body: some View {

        // Main body
        NavigationSplitView {

            // Todo & category list
            List {

                // Creating debug todos and categories
                Button("Create Test Todo") {
                    createTodo()
                }

                Button("Create Test Category + Todo") {
                    createCategoryAndTodo()
                }

                // Split
                Divider()

                // Loop each todo
                ForEach(todos) { todo in

                    // Main body of the todo
                    VStack(alignment: .leading) {

                        // Check for completed todos or not
                        HStack {

                            Image(
                                systemName: todo.isCompleted
                                ? "checkmark.circle.fill"
                                : "circle"
                            )

                            Text(todo.title)
                                .font(.headline)
                        }

                        // Priority information
                        Text(todo.priority.rawValue.capitalized)
                            .font(.caption)

                        // Category name
                        if let category = todo.category {

                            Text(category.name)
                                .font(.caption2)
                        }
                    }
                    .padding(.vertical, 4)
                }
            }
            .navigationTitle("Todos")
            .task { // Load the todos in an async matter
                loadTodos()
            }

        } content: { // Sub-body

            Text("Todo List")

        } detail: { // Inspector

            Text("Inspector")
        }
    }

    // Loading the todos
    private func loadTodos() {

        do {

            todos = try container.todoRepository
                .fetchAllTodos()

        } catch {

            print(error)
        }
    }

    // Creating a todo
    private func createTodo() {

        do {

            _ = try container.todoRepository.createTodo(
                title: "Repository Todo",
                notes: "Created from repository",
                priority: .medium,
                dueDate: nil,
                category: nil
            )

            loadTodos()

        } catch {

            print(error)
        }
    }

    // Creating a category w/ a todo
    private func createCategoryAndTodo() {

        do {

            let category = try container.categoryRepository
                .createCategory(
                    name: "Programming",
                    parent: nil
                )

            _ = try container.todoRepository.createTodo(
                title: "Learn Repository Pattern",
                notes: "",
                priority: .high,
                dueDate: nil,
                category: category
            )

            loadTodos()

        } catch {

            print(error)
        }
    }
}
