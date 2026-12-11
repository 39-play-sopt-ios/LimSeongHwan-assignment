//
//  TodoItem.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import Foundation

struct TodoItem: Identifiable {
    let id: Int
    let title: String
    let dueDate: Date?
    let priority: Priority
    var isCompleted: Bool
}

extension TodoItem {
    enum Priority: Comparable {
        case low, medium, high
    }
}
