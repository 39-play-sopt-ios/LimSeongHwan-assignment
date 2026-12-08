//
//  ToggleTodoCompletionUseCase.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import Foundation

struct ToggleTodoCompletionUseCase {
    private let repository: TodoRepository
    
    init(repository: TodoRepository) {
        self.repository = repository
    }
    
    func execute(_ todo: TodoItem) async throws {
        var updatedTodo = todo
        updatedTodo.isCompleted.toggle()
        try await repository.updateCompletion(of: updatedTodo)
    }
}
