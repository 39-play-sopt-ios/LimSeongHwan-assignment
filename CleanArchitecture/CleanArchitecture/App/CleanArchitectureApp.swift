//
//  CleanArchitectureApp.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import SwiftUI

@main
struct CleanArchitectureApp: App {
    @State private var todoListViewModel = DIContainer().makeTodoListViewModel()
    
    var body: some Scene {
        WindowGroup {
            TodoListView(viewModel: todoListViewModel)
        }
    }
}
