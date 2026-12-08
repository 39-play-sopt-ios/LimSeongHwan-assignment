//
//  MockTodoService.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import Foundation

final class MockTodoService: TodoService {
    private var savedTodos: [TodoDTO]?
    
    func fetchTodos(isCompleted: Bool) async throws -> [TodoDTO] {
        return try loadTodos().filter { $0.isDone == isCompleted }
    }
    
    func updateStatus(todoId: Int, status: TodoDTO.Status) async throws {
        var todos = try loadTodos()
        guard let index = todos.firstIndex(where: { $0.todoId == todoId }) else {
            throw URLError(.badServerResponse)
        }
        
        todos[index].status = status.rawValue
        savedTodos = todos
    }
    
    private func loadTodos() throws -> [TodoDTO] {
        if let savedTodos {
            return savedTodos
        }
        return try JSONDecoder().decode([TodoDTO].self, from: Data(Self.responseJSON.utf8))
    }
}

extension MockTodoService {
    private static let responseJSON = """
    [
        {
            "todoId": 1,
            "content": "장보기",
            "dueDate": null,
            "priority": "LOW",
            "status": "TODO",
            "createdAt": "2026-12-08T09:00:00"
        },
        {
            "todoId": 2,
            "content": "운동하기",
            "dueDate": "2026-12-12",
            "priority": "LOW",
            "status": "TODO",
            "createdAt": "2026-12-07T09:00:00"
        },
        {
            "todoId": 3,
            "content": "7주차 과제 제출하기",
            "dueDate": "2026-12-12",
            "priority": "HIGH",
            "status": "TODO",
            "createdAt": "2026-12-06T09:00:00"
        },
        {
            "todoId": 4,
            "content": "세미나 자료 복습하기",
            "dueDate": "2026-12-05",
            "priority": "MEDIUM",
            "status": "DONE",
            "createdAt": "2026-12-01T09:00:00"
        },
        {
            "todoId": 5,
            "content": "클린 아키텍처 공부하기",
            "dueDate": "2026-12-10",
            "priority": "MEDIUM",
            "status": "TODO",
            "createdAt": "2026-12-08T09:00:00"
        },
        {
            "todoId": 6,
            "content": "Xcode 프로젝트 만들기",
            "dueDate": "2026-12-03",
            "priority": "HIGH",
            "status": "DONE",
            "createdAt": "2026-12-02T09:00:00"
        }
    ]
    """
}
