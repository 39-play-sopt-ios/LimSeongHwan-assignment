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
    
    init(fetchTodosUseCase: FetchTodosUseCase) {
        self.fetchTodosUseCase = fetchTodosUseCase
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
