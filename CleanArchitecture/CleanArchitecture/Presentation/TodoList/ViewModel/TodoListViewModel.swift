//
//  TodoListViewModel.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import Foundation
import Observation

@Observable
final class TodoListViewModel {
    var selectedTab: Tab = .active
    private(set) var todos: [TodoItem] = []
    private(set) var isLoading = false
    
    private let fetchTodosUseCase: FetchTodosUseCase
    private let toggleTodoCompletionUseCase: ToggleTodoCompletionUseCase
    
    init(
        fetchTodosUseCase: FetchTodosUseCase,
        toggleTodoCompletionUseCase: ToggleTodoCompletionUseCase
    ) {
        self.fetchTodosUseCase = fetchTodosUseCase
        self.toggleTodoCompletionUseCase = toggleTodoCompletionUseCase
    }
    
    func fetchTodos() async {
        todos = []
        isLoading = true
        
        do {
            let fetchedTodos = try await fetchTodosUseCase.execute(isCompleted: selectedTab == .completed)
            try Task.checkCancellation()
            todos = fetchedTodos
        } catch {
            if Task.isCancelled { return }
            print("할 일 목록 조회 실패:", error.localizedDescription)
        }
        
        isLoading = false
    }
    
    func toggleCompletion(of todo: TodoItem) async {
        do {
            try await toggleTodoCompletionUseCase.execute(todo)
            todos.removeAll { $0.id == todo.id && $0.isCompleted == todo.isCompleted }
        } catch {
            print("완료 상태 변경 실패:", error.localizedDescription)
        }
    }
}

extension TodoListViewModel {
    enum Tab: CaseIterable {
        case active, completed
        
        var title: String {
            switch self {
            case .active: "할 일"
            case .completed: "완료"
            }
        }
    }
}
