//
//  MyUserDefault.swift
//  TestProject
//
//  Created by Paranjothi iOS MacBook Pro on 31/07/25.
//

import Foundation
import UIKit

class MyUserdefault {
    
    @UserDefault(key: "isDarkModeEnabled", defaultValue: false)
    static var isDarkModeEnabled: Bool
    
    @UserDefault(key: "isLightModeEnabled", defaultValue: false)
    static var isLightModeEnabled: Bool
    
    @UserDefault(key: "isSystemDefaultModeEnabled", defaultValue: true)
    static var isSystemDefaultModeEnabled: Bool
    
    @UserDefault(key: "notificationsEnabled", defaultValue: false)
    static var areNotificationsEnabled: Bool
    
}
//MARK: - Property Wrapper Helper
@propertyWrapper
struct UserDefault<Value> {
    let key: String
    let defaultValue: Value
    var container: UserDefaults = .standard
    
    var wrappedValue: Value {
        get {
            return container.object(forKey: key) as? Value ?? defaultValue
        }
        set {
            // Check whether we're dealing with an optional and remove the object if the new value is nil.
            if let optional = newValue as? AnyOptional, optional.isNil {
                container.removeObject(forKey: key)
            } else {
                container.set(newValue, forKey: key)
                container.synchronize()
            }
        }
    }
}

/// Allows to match for optionals with generics that are defined as non-optional.
protocol AnyOptional {
    /// Returns `true` if `nil`, otherwise `false`.
    var isNil: Bool { get }
}

extension Optional: AnyOptional {
    var isNil: Bool { self == nil }
}

extension UserDefault where Value: ExpressibleByNilLiteral {
    /// Creates a new User Defaults property wrapper for the given key.
    /// - Parameters:
    ///   - key: The key to use with the user defaults store.
    init(key: String, _ container: UserDefaults = .standard) {
        self.init(key: key, defaultValue: nil, container: container)
    }
}
