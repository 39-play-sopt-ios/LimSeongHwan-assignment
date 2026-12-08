//
//  TodoDTO.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import Foundation

struct TodoDTO: Decodable {
    let todoId: Int
    let content: String
    let dueDate: String?
    let priority: String
    let status: String
    let createdAt: String
}

extension TodoDTO {
    func toEntity() -> TodoItem {
        TodoItem(
            id: todoId,
            title: content,
            dueDate: dueDate.flatMap { Self.dateFormatter.date(from: $0) },
            priority: entityPriority,
            isCompleted: status == "DONE"
        )
    }
    
    private var entityPriority: TodoItem.Priority {
        switch priority {
        case "HIGH": .high
        case "LOW": .low
        default: .medium
        }
    }
    
    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()
}
