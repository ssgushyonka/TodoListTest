//
//  RegistrationViewModelPasswordTests.swift
//  TodoListTest
//

import XCTest
@testable import TodoListTest

final class RegistrationViewModelPasswordTests: RegistrationViewModelTests {
    
    func validate(password: String?, confirmPassword: String? = nil) -> (isValid: Bool, error: String?) {
        return viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: password,
            confirmPassword: confirmPassword ?? password
        )
    }
        
    func testValidatePasswordEmpty() {
        let result = validate(password: nil, confirmPassword: "Password123")
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Введите пароль")
    }
    
    func testValidatePasswordTooShort() {
        let result = validate(password: "Pass1")
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Пароль должен содержать минимум 6 символов")
    }
    
    func testValidatePasswordMinimumLength() {
        let result = validate(password: "Pass12")
        XCTAssertNotEqual(result.error, "Пароль должен содержать минимум 6 символов")
    }
    
    func testValidatePasswordNoDigits() {
        let result = validate(password: "Password")
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Пароль должен содержать цифры")
    }
    
    func testValidatePasswordWithDigits() {
        let result = validate(password: "Password123")
        XCTAssertNotEqual(result.error, "Пароль должен содержать цифры")
    }
    
    func testValidatePasswordNoUppercase() {
        let result = validate(password: "password123")
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Пароль должен содержать заглавные буквы")
    }
    
    func testValidatePasswordWithUppercase() {
        let result = validate(password: "Password123")
        XCTAssertNotEqual(result.error, "Пароль должен содержать заглавные буквы")
    }
    
    func testValidatePasswordEdgeCases() {
        let testCases: [(String, String?)] = [
            ("Pass1", "Пароль должен содержать минимум 6 символов"),
            ("password1", "Пароль должен содержать заглавные буквы"),
            ("PASSWORD1", nil),
            ("Pass12", nil),
            ("Pavel123", nil)
        ]
        
        for (password, expectedError) in testCases {
            let result = validate(password: password)
            
            if let expectedError = expectedError {
                XCTAssertFalse(result.isValid)
                XCTAssertEqual(result.error, expectedError)
            } else {
                XCTAssertNotEqual(result.error, "Пароль должен содержать минимум 6 символов")
                XCTAssertNotEqual(result.error, "Пароль должен содержать цифры")
                XCTAssertNotEqual(result.error, "Пароль должен содержать заглавные буквы")
            }
        }
    }
}
