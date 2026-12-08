//
//  TodoRepository.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import Foundation

protocol TodoRepository {
    func fetchTodos(isCompleted: Bool) async throws -> [TodoItem]
    func updateCompletion(of todo: TodoItem) async throws
}
