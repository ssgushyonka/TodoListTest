//
//  RegistrationViewModelRegisterUserTests.swift
//  TodoListTest
//
//

import XCTest
@testable import TodoListTest

final class RegistrationViewModelRegisterUserTests: RegistrationViewModelTests {
    
    func makeUser(
        firstName: String = "Pavel",
        lastName: String = "Ivanov",
        birthDate: Date = Date(),
        password: String = "Password123"
    ) -> User {
        return User(
            firstName: firstName,
            lastName: lastName,
            birthDate: birthDate,
            password: password
        )
    }
    
    func savedUser() -> User {
        guard let user = mockUserDefaults.savedValue as? User else {
            XCTFail("Сохраненное значение не является User")
            fatalError("Invalid saved value")
        }
        return user
    }

    func testRegisterUserSavesData() {
        let testUser = makeUser(birthDate: createDate(from: "01.01.1990"))
        
        viewModel.registerUser(data: testUser)
        
        XCTAssertNotNil(mockUserDefaults.savedValue)
        XCTAssertEqual(mockUserDefaults.savedKey, "currentUser")
    }
    
    func testRegisterUserSavesCorrectUserData() {
        let testDate = createDate(from: "15.05.1985")
        let testUser = makeUser(birthDate: testDate, password: "SecurePass456")
        
        viewModel.registerUser(data: testUser)
        
        let savedUser = savedUser()
        XCTAssertEqual(savedUser.firstName, testUser.firstName)
        XCTAssertEqual(savedUser.lastName, testUser.lastName)
        XCTAssertEqual(savedUser.birthDate, testUser.birthDate)
        XCTAssertEqual(savedUser.password, testUser.password)
    }
    
    func testRegisterUserSavesWithCorrectProperties() {
        let testUser = makeUser(
            birthDate: createDate(from: "20.03.1995"),
            password: "TestPass123"
        )
        viewModel.registerUser(data: testUser)
        
        let savedUser = savedUser()
        XCTAssertEqual(savedUser.firstName, "Pavel")
        XCTAssertEqual(savedUser.lastName, "Ivanov")
        XCTAssertEqual(savedUser.password, "TestPass123")
        
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy"
        let savedDateString = formatter.string(from: savedUser.birthDate)
        XCTAssertEqual(savedDateString, "20.03.1995")
    }
    
    func testRegisterUserMultipleCalls() {
        let testUser1 = makeUser(
            birthDate: createDate(from: "01.01.1990"),
            password: "Password123"
        )
        let testUser2 = makeUser(
            birthDate: createDate(from: "02.02.1991"),
            password: "NewPassword456"
        )
        
        viewModel.registerUser(data: testUser1)
        viewModel.registerUser(data: testUser2)
        
        let savedUser = savedUser()
        XCTAssertEqual(savedUser.password, "NewPassword456")
    }
}
