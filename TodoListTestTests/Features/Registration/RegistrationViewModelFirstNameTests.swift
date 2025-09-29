//
//  RegistrationViewModelFirstNameTests.swift
//  TodoListTest
//
//

import XCTest
@testable import TodoListTest

final class RegistrationViewModelFirstNameTests: RegistrationViewModelTests {
    
    func testValidateFirstNameEmpty() {
        // Arrange
        let emptyFirstName: String? = nil
        
        // Act
        let result = viewModel.validateRegistration(
            firstName: emptyFirstName,
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: "Password123",
            confirmPassword: "Password123"
        )
        
        // Assert
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Введите имя")
    }
    
    func testValidateFirstNameTooShort() {
        let shortFirstName = "P"
        
        let result = viewModel.validateRegistration(
            firstName: shortFirstName,
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: "Password123",
            confirmPassword: "Password123"
        )
        
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Имя должно содержать минимум 2 символа")
    }
    
    func testValidateFirstNameValid() {
        let validFirstName = "Pavel"
        
        let result = viewModel.validateRegistration(
            firstName: validFirstName,
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: "Password123",
            confirmPassword: "Password123"
        )
        
        XCTAssertNotEqual(result.error, "Введите имя")
        XCTAssertNotEqual(result.error, "Имя должно содержать минимум 2 символа")
    }
}
