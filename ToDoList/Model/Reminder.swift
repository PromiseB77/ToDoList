//
//  Reminder.swift
//  ToDoList
//
//  Created by Promise Barua on 26/7/25.
//

import Foundation

struct Reminder: Identifiable, Codable {
  var id = UUID()
  var title: String
  var isCompleted = false
}


extension Reminder {
  static let samples = [
    Reminder(title: "Visit Budhist Temple", isCompleted: true),
    Reminder(title: "Get Water"),
    Reminder(title: "Pray to Buddha"),
    Reminder(title: "Come home"),
  ]
}
