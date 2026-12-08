//
//  DefaultTodoRepository.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import Foundation

struct DefaultTodoRepository: TodoRepository {
    private let service: TodoService
    
    init(service: TodoService) {
        self.service = service
    }
    
    func fetchTodos(isCompleted: Bool) async throws -> [TodoItem] {
        let todos = try await service.fetchTodos(isCompleted: isCompleted)
        return todos.map { $0.toEntity() }
    }
    
    func updateCompletion(of todo: TodoItem) async throws {
        try await service.updateStatus(todoId: todo.id, status: todo.isCompleted ? .done : .todo)
    }
}
