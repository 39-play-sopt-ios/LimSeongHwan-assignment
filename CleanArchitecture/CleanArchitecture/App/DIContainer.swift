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
        let fetchTodosUseCase = FetchTodosUseCase(repository: todoRepository)
        return TodoListViewModel(fetchTodosUseCase: fetchTodosUseCase)
    }
}
