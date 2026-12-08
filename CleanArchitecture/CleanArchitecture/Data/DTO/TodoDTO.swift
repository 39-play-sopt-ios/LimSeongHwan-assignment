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
    var status: String
    let createdAt: String
}

extension TodoDTO {
    enum Status: String {
        case todo = "TODO"
        case done = "DONE"
    }
    
    var isDone: Bool {
        status == Status.done.rawValue
    }
    
    func toEntity() -> TodoItem {
        TodoItem(
            id: todoId,
            title: content,
            dueDate: dueDate.flatMap { Self.dateFormatter.date(from: $0) },
            priority: entityPriority,
            isCompleted: isDone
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
