//
//  DIContainer.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import Foundation

struct DIContainer {
    private let todoRepository: TodoRepository
    
    init() {
        let todoService = MockTodoService()
        todoRepository = DefaultTodoRepository(service: todoService)
    }
    
    func makeTodoListViewModel() -> TodoListViewModel {
        TodoListViewModel(
            fetchTodosUseCase: FetchTodosUseCase(repository: todoRepository),
            toggleTodoCompletionUseCase: ToggleTodoCompletionUseCase(repository: todoRepository)
        )
    }
}
