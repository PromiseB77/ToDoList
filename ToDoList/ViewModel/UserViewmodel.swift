//
//  UserViewmodel.swift
//  ToDoList
//
//  Created by Promise Barua on 19/1/26.
//

import SwiftUI

class RegistrationViewModel: ObservableObject {
    @Published var errorMessage: String?
    @Published var isRegistered = false

    func register(user: User) {
        errorMessage = nil
        isRegistered = true
        
        save(user: user)
        let registeredUsers = loadUsers()
        dump(registeredUsers)
    }
    
    func save(user: User) {
        let url = FileStorage.fileURL(fileName: "RegisteredUser.json")

        var users = loadUsers()
        users.append(user)

        do {
            let data = try JSONEncoder().encode(users)
            try data.write(to: url, options: [.atomic])
        } catch {
            print("Failed to save users:", error)
        }
    }

    
    func loadUsers() -> [User] {
        let url = FileStorage.fileURL(fileName: "RegisteredUser.json")

        guard FileManager.default.fileExists(atPath: url.path) else {
            return []
        }

        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode([User].self, from: data)
        } catch {
            print("Failed to load users:", error)
            return []
        }
    }
}
