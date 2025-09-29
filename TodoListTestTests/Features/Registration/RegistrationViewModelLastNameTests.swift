//
//  RegistrationViewModelLastNameTests.swift
//  TodoListTest
//
//

import XCTest
@testable import TodoListTest

final class RegistrationViewModelLastNameTests: RegistrationViewModelTests {
    
    func testValidateLastNameEmpty() {
        let emptyLastName: String? = nil
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: emptyLastName,
            birthDate: "01.01.1990",
            password: "Password123",
            confirmPassword: "Password123"
        )
        
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Введите фамилию")
    }
    
    func testValidateLastNameTooShort() {
        let shortLastName = "I"
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: shortLastName,
            birthDate: "01.01.1990",
            password: "Password123",
            confirmPassword: "Password123"
        )
        
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Фамилия должна содержать минимум 2 символа")
    }
    
    func testValidateLastNameValid() {
        let validLastName = "Ivanov"
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: validLastName,
            birthDate: "01.01.1990",
            password: "Password123",
            confirmPassword: "Password123"
        )
        
        XCTAssertNotEqual(result.error, "Введите фамилию")
        XCTAssertNotEqual(result.error, "Фамилия должна содержать минимум 2 символа")
    }
}
