//
//  TodoViewModel.swift
//  JustDo
//
//  Created by Shuto Kurihara on 2026/01/05.
//


import Foundation
import Combine

class TodoViewModel: ObservableObject {
    @Published var todos: [TodoItem] = []
    
    // タスク追加
    func addTodo(title: String) {
        guard !title.isEmpty else { return }
        todos.append(TodoItem(title: title))
    }
    
    // タスク削除（SwiftUI に依存しない）
    func deleteTodo(at offsets: IndexSet) {
        for index in offsets {
            todos.remove(at: index)
        }
    }
    
    // 完了状態の切り替え
    func toggleCompleted(for todo: TodoItem) {
        guard let index = todos.firstIndex(where: { $0.id == todo.id }) else { return }
        todos[index].isCompleted.toggle()
    }
}


