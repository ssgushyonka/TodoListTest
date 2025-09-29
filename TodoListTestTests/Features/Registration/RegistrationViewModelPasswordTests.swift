//
//  RegistrationViewModelPasswordTests.swift
//  TodoListTest
//
//

import XCTest
@testable import TodoListTest

final class RegistrationViewModelPasswordTests: RegistrationViewModelTests {
    
    func testValidatePasswordEmpty() {
        let emptyPassword: String? = nil
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: emptyPassword,
            confirmPassword: "Password123"
        )
        
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Введите пароль")
    }
    
    func testValidatePasswordTooShort() {
        let shortPassword = "Pass1"
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: shortPassword,
            confirmPassword: shortPassword
        )
        
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Пароль должен содержать минимум 6 символов")
    }
    
    func testValidatePasswordMinimumLength() {
        let minLengthPassword = "Pass12"
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: minLengthPassword,
            confirmPassword: minLengthPassword
        )
        
        XCTAssertNotEqual(result.error, "Пароль должен содержать минимум 6 символов")
    }
    
    func testValidatePasswordNoDigits() {
        let passwordWithoutDigits = "Password"
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: passwordWithoutDigits,
            confirmPassword: passwordWithoutDigits
        )
        
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Пароль должен содержать цифры")
    }
    
    func testValidatePasswordWithDigits() {
        let passwordWithDigits = "Password123"
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: passwordWithDigits,
            confirmPassword: passwordWithDigits
        )
        
        XCTAssertNotEqual(result.error, "Пароль должен содержать цифры")
    }
    
    func testValidatePasswordNoUppercase() {
        let passwordWithoutUppercase = "password123"
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: passwordWithoutUppercase,
            confirmPassword: passwordWithoutUppercase
        )
        
        XCTAssertFalse(result.isValid)
        XCTAssertEqual(result.error, "Пароль должен содержать заглавные буквы")
    }
    
    func testValidatePasswordWithUppercase() {
        let passwordWithUppercase = "Password123"
        
        let result = viewModel.validateRegistration(
            firstName: "Pavel",
            lastName: "Ivanov",
            birthDate: "01.01.1990",
            password: passwordWithUppercase,
            confirmPassword: passwordWithUppercase
        )
        
        XCTAssertNotEqual(result.error, "Пароль должен содержать заглавные буквы")
    }
    
    func testValidatePasswordEdgeCases() {
        let testCases = [
            ("Pass1", "Пароль должен содержать минимум 6 символов"),
            ("password1", "Пароль должен содержать заглавные буквы"),
            ("PASSWORD1", nil),
            ("Pass12", nil),
            ("Pavel123", nil)
        ]
        
        for (password, expectedError) in testCases {
            let result = viewModel.validateRegistration(
                firstName: "Pavel",
                lastName: "Ivanov",
                birthDate: "01.01.1990",
                password: password,
                confirmPassword: password
            )
            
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
