//
//  CoreDataServiceTests.swift
//  TodoListTestTests
//

import XCTest
import CoreData
@testable import TodoListTest

final class CoreDataServiceTests: XCTestCase {
    var service: CoreDataService!
    var container: NSPersistentContainer!

    override func setUp() {
        super.setUp()

        container = NSPersistentContainer(name: "TodoModel")

        let description = NSPersistentStoreDescription()
        description.type = NSInMemoryStoreType
        container.persistentStoreDescriptions = [description]

        let exp = expectation(description: "Load Core Data")
        container.loadPersistentStores { _, error in
            XCTAssertNil(error)
            exp.fulfill()
        }
        wait(for: [exp], timeout: 1.0)

        service = CoreDataService(context: container.viewContext)
    }

    override func tearDown() {
        service = nil
        container = nil
        super.tearDown()
    }

    func testSaveTask() {
        let todo = service.saveTodo(title: "Test task")
        XCTAssertNotNil(todo)
        XCTAssertEqual(todo?.title, "Test task")

        let all = service.fetchTodos()
        XCTAssertEqual(all.count, 1)
    }

    func testSaveTodoWithEmptyTitleReturnsNil() {
        let todo = service.saveTodo(title: "   ")
        XCTAssertNil(todo)
        XCTAssertTrue(service.fetchTodos().isEmpty)
    }

    func testUpdateTask() {
        guard let todo = service.saveTodo(title: "Old") else {
            XCTFail("Failed to save")
            return
        }
        service.updateTodo(todo, newTitle: "New", isCompleted: true)

        let all = service.fetchTodos()
        XCTAssertEqual(all.first?.title, "New")
        XCTAssertTrue(all.first?.isCompleted ?? false)
    }

    func testDeleteTask() {
        guard let todo = service.saveTodo(title: "Delete") else {
            XCTFail("Failed to save")
            return
        }
        service.deleteTodo(todo)

        let all = service.fetchTodos()
        XCTAssertTrue(all.isEmpty)
    }

    func testFetchTaskReturnsSortedByCreatedAt() {
        let todo1 = service.saveTodo(title: "First")!
        sleep(1)
        let todo2 = service.saveTodo(title: "Second")!

        let all = service.fetchTodos()
        XCTAssertEqual(all.first, todo2)
        XCTAssertEqual(all.last, todo1)
    }
}
