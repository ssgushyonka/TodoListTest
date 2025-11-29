import XCTest
@testable import TodoListTest

final class CoreDataServiceTests: XCTestCase {

    var stack: InMemoryCoreDataStack!
    var service: CoreDataService!

    override func setUp() {
        stack = InMemoryCoreDataStack()
        service = CoreDataService(context: stack.context)
    }

    override func tearDown() {
        stack = nil
        service = nil
    }

    func testSaveTodoCreatesRecord() {
        let todo = service.saveTodo(title: "Test")
        XCTAssertNotNil(todo)
        XCTAssertEqual(todo?.title, "Test")
    }

    func testFetchTodosReturnsSortedByDate() {
        service.saveTodo(title: "1")
        sleep(1)
        service.saveTodo(title: "2")

        let todos = service.fetchTodos()

        XCTAssertEqual(todos.first?.title, "2")
        XCTAssertEqual(todos.last?.title, "1")
    }

    func testUpdateTodoChangesFields() {
        let todo = service.saveTodo(title: "Hello")!
        service.updateTodo(todo, newTitle: "Updated", isCompleted: true)
        let fetched = service.fetchTodos().first

        XCTAssertEqual(fetched?.title, "Updated")
        XCTAssertEqual(fetched?.isCompleted, true)
    }

    func testDeleteTodoRemovesFromCoreData() {
        let todo = service.saveTodo(title: "Temp")!
        service.deleteTodo(todo)
        XCTAssertTrue(service.fetchTodos().isEmpty)
    }
}
