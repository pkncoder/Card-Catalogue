//
//  TodoPriority.swift
//  Card Catalogue
//
//  Created by Kia Preston on 5/18/26.
//

import Foundation

// Priority information
// TODO: Either change the priority system, or add something for how they are listed
enum TodoPriority: String, Codable, CaseIterable {
    case low
    case medium
    case high
}
