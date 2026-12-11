//
//  TodoRowView.swift
//  CleanArchitecture
//
//  Created by 성환 on 12/8/26.
//

import SwiftUI

struct TodoRowView: View {
    let todo: TodoItem
    let onToggleTap: () -> Void
    
    var body: some View {
        HStack(spacing: 4) {
            Button {
                onToggleTap()
            } label: {
                Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(todo.isCompleted ? .green : .gray)
                    .frame(width: 44, height: 44)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .accessibilityLabel(todo.isCompleted ? "완료 취소" : "완료")
            
            VStack(alignment: .leading, spacing: 4) {
                Text(todo.title)
                
                if let dueDate = todo.dueDate {
                    Text(dueDate, format: .dateTime.month().day().locale(Locale(identifier: "ko_KR")))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }
            
            Spacer()
            
            Text(priorityText)
                .font(.caption)
                .foregroundStyle(priorityColor)
        }
    }
    
    private var priorityText: String {
        switch todo.priority {
        case .high: "높음"
        case .medium: "보통"
        case .low: "낮음"
        }
    }
    
    private var priorityColor: Color {
        switch todo.priority {
        case .high: .red
        case .medium: .orange
        case .low: .gray
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        TodoRowView(todo: TodoItem(id: 1, title: "과제 제출하기", dueDate: .now, priority: .high, isCompleted: false)) {}
        TodoRowView(todo: TodoItem(id: 2, title: "장보기", dueDate: nil, priority: .low, isCompleted: true)) {}
    }
    .padding()
}
