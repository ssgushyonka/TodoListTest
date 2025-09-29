//
//  RegistrationViewModelBirthDateTests.swift
//  TodoListTest
//
//

import XCTest
@testable import TodoListTest

final class RegistrationViewModelBirthDateTests: RegistrationViewModelTests {
    
    func testValidateBirthDateEmpty() {
        let emptyBirthDate: String? = nil
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: emptyBirthDate,
            password: "Password123",
            confirmPassword: "Password123"
        )
        
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Выберите дату рождения")
    }
    
    func testValidateBirthDateValid() {
        let validBirthDate = "01.01.1990"
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: validBirthDate,
            password: "Password123",
            confirmPassword: "Password123"
        )
        
        XCTAssertNotEqual(result.error, "Выберите дату рождения")
    }
}
