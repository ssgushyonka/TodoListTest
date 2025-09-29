//
//  TodoViewModel.swift
//  TodoListTest
//
//

import Foundation

final class TodoViewModel {
    
    private let coreDataService: CoreDataServiceProtocol
    private var todos: [TodoItem] = []
    
    var onTodosUpdated: (() -> Void)?
    var onError: ((String) -> Void)?
    
    init(coreDataService: CoreDataServiceProtocol) {
        self.coreDataService = coreDataService
        loadTodos()
    }
    
    var numberOfTodos: Int {
        return todos.count
    }
    
    func todo(at index: Int) -> TodoItem {
        return todos[index]
    }
    
    func loadTodos() {
        todos = coreDataService.fetchTodos()
        onTodosUpdated?()
    }
    
    func addTodo(title: String) {
        guard let _ = coreDataService.saveTodo(title: title) else {
            onError?("Не удалось создать задачу")
            return
        }
        loadTodos()
    }
    
    func toggleTodoCompletion(at index: Int) {
        let todo = todos[index]
        coreDataService.updateTodo(todo, newTitle: todo.title, isCompleted: !todo.isCompleted)
        loadTodos()
    }
    
    func updateTodo(at index: Int, newTitle: String) {
        guard !newTitle.trimmingCharacters(in: .whitespaces).isEmpty else {
            onError?("Название не может быть пустым")
            return
        }
        
        let todo = todos[index]
        coreDataService.updateTodo(todo, newTitle: newTitle, isCompleted: false)
        loadTodos()
    }
    
    func deleteTodo(at index: Int) {
        let todo = todos[index]
        coreDataService.deleteTodo(todo)
        loadTodos()
    }
}
