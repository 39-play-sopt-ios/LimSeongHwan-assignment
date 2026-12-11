//
//  TodoListView.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import SwiftUI

struct TodoListView: View {
    @Bindable var viewModel: TodoListViewModel
    
    var body: some View {
        VStack(spacing: 0) {
            tabPicker
            todoList
        }
        .task(id: viewModel.selectedTab) {
            await viewModel.fetchTodos()
        }
    }
    
    private var tabPicker: some View {
        Picker("할 일 상태", selection: $viewModel.selectedTab) {
            ForEach(TodoListViewModel.Tab.allCases, id: \.self) { tab in
                Text(tab.title)
                    .tag(tab)
            }
        }
        .pickerStyle(.segmented)
        .padding()
    }
    
    private var todoList: some View {
        List(viewModel.todos) { todo in
            TodoRowView(todo: todo) {
                Task {
                    await viewModel.toggleCompletion(of: todo)
                }
            }
        }
        .listStyle(.plain)
        .overlay {
            if viewModel.isLoading {
                ProgressView()
            }
        }
    }
}

#Preview {
    let service = MockTodoService()
    let repository = DefaultTodoRepository(service: service)
    let viewModel = TodoListViewModel(
        fetchTodosUseCase: FetchTodosUseCase(repository: repository),
        toggleTodoCompletionUseCase: ToggleTodoCompletionUseCase(repository: repository)
    )
    
    TodoListView(viewModel: viewModel)
}
