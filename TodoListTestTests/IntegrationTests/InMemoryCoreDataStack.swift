import XCTest
import CoreData
@testable import TodoListTest

// MARK: - In-Memory CoreData Stack
final class InMemoryCoreDataStack {
    lazy var persistentContainer: NSPersistentContainer = {
        let container = NSPersistentContainer(name: "TodoModel")

        let description = NSPersistentStoreDescription()
        description.type = NSInMemoryStoreType
        container.persistentStoreDescriptions = [description]

        container.loadPersistentStores { _, error in
            XCTAssertNil(error)
        }
        return container
    }()

    var context: NSManagedObjectContext {
        persistentContainer.viewContext
    }
}

// MARK: - Tests
final class TodoListIntegrationTests: XCTestCase {

    var coreDataStack: InMemoryCoreDataStack!
    var coreDataService: CoreDataService!
    var viewModel: TodoViewModel!

    override func setUp() {
        super.setUp()
        coreDataStack = InMemoryCoreDataStack()
        coreDataService = CoreDataService(context: coreDataStack.context)
        viewModel = TodoViewModel(coreDataService: coreDataService)
    }

    override func tearDown() {
        coreDataStack = nil
        coreDataService = nil
        viewModel = nil
        super.tearDown()
    }

    // MARK: — CORE DATA SERVICE TESTS

    func testSaveTodoCreatesRecord() {
        let todo = coreDataService.saveTodo(title: "Test Task")

        XCTAssertNotNil(todo)
        XCTAssertEqual(todo?.title, "Test Task")
        XCTAssertEqual(todo?.isCompleted, false)

        let all = coreDataService.fetchTodos()
        XCTAssertEqual(all.count, 1)
    }

    func testFetchTodosReturnsSortedByDate() {
        coreDataService.saveTodo(title: "1")
        sleep(1)
        coreDataService.saveTodo(title: "2")

        let todos = coreDataService.fetchTodos()

        XCTAssertEqual(todos.first?.title, "2")
        XCTAssertEqual(todos.last?.title, "1")
    }

    func testUpdateTodoChangesFields() {
        let todo = coreDataService.saveTodo(title: "Initial")!

        coreDataService.updateTodo(todo, newTitle: "Updated", isCompleted: true)

        let fetched = coreDataService.fetchTodos().first

        XCTAssertEqual(fetched?.title, "Updated")
        XCTAssertEqual(fetched?.isCompleted, true)
    }

    func testDeleteTodoRemovesFromCoreData() {
        let todo = coreDataService.saveTodo(title: "Temp")!

        coreDataService.deleteTodo(todo)

        let todos = coreDataService.fetchTodos()
        XCTAssertTrue(todos.isEmpty)
    }

    // MARK: — VIEWMODEL + COREDATA INTEGRATION TESTS

    func testViewModelAddTodoAddsToCoreData() {
        viewModel.addTodo(title: "New Task")

        XCTAssertEqual(viewModel.numberOfTodos, 1)
        XCTAssertEqual(viewModel.todo(at: 0).title, "New Task")
    }

    func testViewModelToggleCompletionUpdatesCoreData() {
        viewModel.addTodo(title: "Test")
        let todo = viewModel.todo(at: 0)

        XCTAssertFalse(todo.isCompleted)

        viewModel.toggleTodoCompletion(at: 0)

        let updated = viewModel.todo(at: 0)
        XCTAssertTrue(updated.isCompleted)
    }

    func testViewModelDeleteTodoRemovesFromCoreData() {
        viewModel.addTodo(title: "Delete me")

        viewModel.deleteTodo(at: 0)

        XCTAssertEqual(viewModel.numberOfTodos, 0)
    }

    func testUpdateTodoRejectsEmptyTitle() {
        viewModel.addTodo(title: "Task")

        var errorMessage: String?

        viewModel.onError = { message in
            errorMessage = message
        }

        viewModel.updateTodo(at: 0, newTitle: "  ")

        XCTAssertEqual(errorMessage, "Название не может быть пустым")
    }
}

// MARK: — USER DEFAULTS INTEGRATION TESTS

final class UserDefaultsManagerIntegrationTests: XCTestCase {

    var userDefaults: UserDefaults!
    var manager: UserDefaultsManager!

    override func setUp() {
        super.setUp()
        userDefaults = UserDefaults(suiteName: "TestDefaults")
        userDefaults.removePersistentDomain(forName: "TestDefaults")
        manager = UserDefaultsManager(userDefaults: userDefaults)
    }

    override func tearDown() {
        manager = nil
        userDefaults.removePersistentDomain(forName: "TestDefaults")
        super.tearDown()
    }

    func testSaveAndLoadUser() {
        let user = User(firstName: "John",
                        lastName: "Doe",
                        birthDate: Date(),
                        password: "Password1")

        manager.save(user, forKey: "currentUser")

        let loaded = manager.getUser()

        XCTAssertNotNil(loaded)
        XCTAssertEqual(loaded?.firstName, "John")
        XCTAssertEqual(loaded?.lastName, "Doe")
    }
}
