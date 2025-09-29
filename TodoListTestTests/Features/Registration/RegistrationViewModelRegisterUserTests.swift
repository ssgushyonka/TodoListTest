//
//  RegistrationViewModelRegisterUserTests.swift
//  TodoListTest
//
//

import XCTest
@testable import TodoListTest

final class RegistrationViewModelRegisterUserTests: RegistrationViewModelTests {
    
    func testRegisterUserSavesData() {
        let testUser = User(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: createDate(from: "01.01.1990"),
            password: "Password123"
        )
        
        viewModel.registerUser(data: testUser)
        
        XCTAssertNotNil(mockUserDefaults.savedValue)
        XCTAssertEqual(mockUserDefaults.savedKey, "currentUser")
    }
    
    func testRegisterUserSavesCorrectUserData() {
        let testDate = createDate(from: "15.05.1985")
        let testUser = User(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: testDate,
            password: "SecurePass456"
        )
        
        viewModel.registerUser(data: testUser)
        
        XCTAssertNotNil(mockUserDefaults.savedValue)
        
        if let savedUser = mockUserDefaults.savedValue as? User {
            XCTAssertEqual(savedUser.firstName, testUser.firstName)
            XCTAssertEqual(savedUser.lastName, testUser.lastName)
            XCTAssertEqual(savedUser.birthDate, testUser.birthDate)
            XCTAssertEqual(savedUser.password, testUser.password)
        } else {
            XCTFail("Сохраненное значение не является User")
        }
    }
    
    func testRegisterUserSavesWithCorrectProperties() {
        let testUser = User(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: createDate(from: "20.03.1995"),
            password: "TestPass123"
        )
        
        viewModel.registerUser(data: testUser)
        
        if let savedUser = mockUserDefaults.savedValue as? User {
            XCTAssertEqual(savedUser.firstName, "Pavel")
            XCTAssertEqual(savedUser.lastName, "Ivanov")
            XCTAssertEqual(savedUser.password, "TestPass123")
            
            let formatter = DateFormatter()
            formatter.dateFormat = "dd.MM.yyyy"
            let savedDateString = formatter.string(from: savedUser.birthDate)
            XCTAssertEqual(savedDateString, "20.03.1995")
        } else {
            XCTFail("Не удалось преобразовать сохраненные данные в User")
        }
    }
    
    func testRegisterUserMultipleCalls() {
        let testUser1 = User(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: createDate(from: "01.01.1990"),
            password: "Password123"
        )
        
        let testUser2 = User(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: createDate(from: "02.02.1991"),
            password: "NewPassword456"
        )
        
        viewModel.registerUser(data: testUser1)
        viewModel.registerUser(data: testUser2)
        
        if let savedUser = mockUserDefaults.savedValue as? User {
            XCTAssertEqual(savedUser.password, "NewPassword456")
        } else {
            XCTFail("Не удалось преобразовать сохраненные данные в User")
        }
    }
}

