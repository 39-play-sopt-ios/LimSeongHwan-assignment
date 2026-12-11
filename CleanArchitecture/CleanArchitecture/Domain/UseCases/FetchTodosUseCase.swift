//
//  FetchTodosUseCase.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import Foundation

struct FetchTodosUseCase {
    private let repository: TodoRepository
    
    init(repository: TodoRepository) {
        self.repository = repository
    }
    
    func execute(isCompleted: Bool) async throws -> [TodoItem] {
        let todos = try await repository.fetchTodos(isCompleted: isCompleted)
        return todos.sorted { isMoreUrgent($0, than: $1) }
    }
    
    private func isMoreUrgent(_ lhs: TodoItem, than rhs: TodoItem) -> Bool {
        let lhsDueDate = lhs.dueDate ?? .distantFuture
        let rhsDueDate = rhs.dueDate ?? .distantFuture
        
        if lhsDueDate == rhsDueDate {
            return lhs.priority > rhs.priority
        }
        return lhsDueDate < rhsDueDate
    }
}
