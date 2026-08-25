//
//  CategoryRepositoryProtocol.swift
//  Card Catalogue
//
//  Created by Kia Preston on 5/18/26.
//

import Foundation

protocol CategoryRepositoryProtocol {

    // Fetching
    func fetchRootCategories() throws -> [TodoCategory]
    func fetchAllCategories() throws -> [TodoCategory]

    // Creation
    func createCategory(
        name: String,
        parent: TodoCategory?
    ) throws -> TodoCategory

    // Updating
    func updateCategory(
        _ category: TodoCategory
    ) throws

    // Deletion
    func deleteCategory(
        _ category: TodoCategory
    ) throws
}
