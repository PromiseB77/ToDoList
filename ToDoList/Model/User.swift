//
//  UserRegistration.swift
//  ToDoList
//
//  Created by Promise Barua on 19/1/26.
//

import Foundation

struct User: Identifiable, Codable {
    var id = UUID()
    let name: String
    let phoneNumber: String
    let email: String
    let address: String?
    let password: String
}
