//
//  RegistrationViewModelConfirmPasswordTests.swift
//  TodoListTest
//
//

import XCTest
@testable import TodoListTest

final class RegistrationViewModelConfirmPasswordTests: RegistrationViewModelTests {
    
    func testValidateConfirmPasswordEmpty() {
        let emptyConfirmPassword: String? = nil
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: "Password123",
            confirmPassword: emptyConfirmPassword
        )
        
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Подтвердите пароль")
    }
    
    func testValidateConfirmPasswordMismatch() {
        let password = "Password123"
        let differentPassword = "DifferentPassword123"
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: password,
            confirmPassword: differentPassword
        )
        
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Пароли не совпадают")
    }
    
    func testValidateConfirmPasswordMatch() {
        let matchingPassword = "Password123"
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: matchingPassword,
            confirmPassword: matchingPassword
        )
        
        XCTAssertNotEqual(result.error, "Подтвердите пароль")
        XCTAssertNotEqual(result.error, "Пароли не совпадают")
    }
}
