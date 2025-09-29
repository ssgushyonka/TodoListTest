//
//  CoreDataService.swift
//  TodoListTest
//
//

import Foundation
import CoreData
import UIKit

protocol CoreDataServiceProtocol {
    func fetchTodos() -> [TodoItem]
    func saveTodo(title: String) -> TodoItem?
    func updateTodo(_ todo: TodoItem, newTitle: String?, isCompleted: Bool?)
    func deleteTodo(_ todo: TodoItem)
}

final class CoreDataService: CoreDataServiceProtocol {
    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext =
         (UIApplication.shared.delegate as! AppDelegate).persistentContainer.viewContext) {
        self.context = context
    }

    private func saveContext() {
        if context.hasChanges {
            try? context.save()
        }
    }

    func fetchTodos() -> [TodoItem] {
        let request: NSFetchRequest<TodoItem> = TodoItem.fetchRequest()
        request.sortDescriptors = [NSSortDescriptor(key: "createdAt", ascending: false)]
        return (try? context.fetch(request)) ?? []
    }

    func saveTodo(title: String) -> TodoItem? {
        guard !title.trimmingCharacters(in: .whitespaces).isEmpty else { return nil }
        let todo = TodoItem(context: context)
        todo.id = UUID()
        todo.title = title
        todo.isCompleted = false
        todo.createdAt = Date()
        todo.updatedAt = Date()
        saveContext()
        return todo
    }

    func updateTodo(_ todo: TodoItem, newTitle: String?, isCompleted: Bool?) {
        if let newTitle = newTitle { todo.title = newTitle }
        if let isCompleted = isCompleted { todo.isCompleted = isCompleted }
        todo.updatedAt = Date()
        saveContext()
    }

    func deleteTodo(_ todo: TodoItem) {
        context.delete(todo)
        saveContext()
    }
}
