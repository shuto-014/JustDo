//
//  TodoListView.swift
//  JustDo
//
//  Created by Shuto Kurihara on 2026/01/05.
//


import SwiftUI

struct TodoListView: View {
    @StateObject private var viewModel = TodoViewModel()
    @State private var newTodoTitle: String = ""
    
    var body: some View {
        NavigationStack {
            VStack {
                // 入力エリア
                HStack {
                    TextField("やることを書く!", text: $newTodoTitle)
                        .onSubmit {
                            viewModel.addTodo(title: newTodoTitle)
                            newTodoTitle = ""
                        }
                }
                .padding()
                
                // タスク一覧
                List {
                    ForEach(viewModel.todos) { todo in
                        HStack {
                            Image(systemName: todo.isCompleted ? "checkmark.circle.fill" : "circle")
                                .onTapGesture {
                                    viewModel.toggleCompleted(for: todo)
                                }
                            
                            Text(todo.title)
                                .strikethrough(todo.isCompleted)
                                .foregroundColor(todo.isCompleted ? .gray : .primary)
                        }
                    }
                    .onDelete(perform: viewModel.deleteTodo)
                }
            }
            .navigationTitle("Today")
        }
    }
}

#Preview {
    TodoListView()
}

