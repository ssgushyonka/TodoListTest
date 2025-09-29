//
//  RegistrationViewModelTests.swift
//  TodoListTest
//
//

import Foundation
import XCTest
import Testing
@testable import TodoListTest

final class MockUserDefaultsManager: UserDefaultsManagerProtocol {
    private(set) var savedValue: Encodable?
    private(set) var savedKey: String?
    private(set) var removedKey: String?
    
    func save<T: Encodable>(_ value: T, forKey key: String) {
        savedValue = value
        savedKey = key
    }
    
    func load<T: Decodable>(_ type: T.Type, forKey key: String) -> T? {
        return nil
    }
    
    func getUser() -> User? {
        return nil
    }
    
    func remove(forKey key: String) {
        removedKey = key
    }
}
