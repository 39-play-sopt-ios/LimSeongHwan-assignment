//
//  TodoService.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import Foundation

protocol TodoService {
    func fetchTodos(isCompleted: Bool) async throws -> [TodoDTO]
    func updateStatus(todoId: Int, status: TodoDTO.Status) async throws
}
