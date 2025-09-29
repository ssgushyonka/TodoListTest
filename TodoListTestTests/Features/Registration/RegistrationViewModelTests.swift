//
//  RegistrationViewModelTests.swift
//  TodoListTest
//
//

import Foundation
import XCTest
import Testing
@testable import TodoListTest

class RegistrationViewModelTests: XCTestCase {
    
    var viewModel: RegistrationViewModel!
    var mockUserDefaults: MockUserDefaultsManager!
    
    override func setUp() {
        super.setUp()
        mockUserDefaults = MockUserDefaultsManager()
        viewModel = RegistrationViewModel(userdefaults: mockUserDefaults)
    }
    
    override func tearDown() {
        viewModel = nil
        mockUserDefaults = nil
        super.tearDown()
    }
    
    func createDate(from string: String) -> Date {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy"
        return formatter.date(from: string)!
    }
}
