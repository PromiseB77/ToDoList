//
//  Reminder.swift
//  ToDoList
//
//  Created by Promise Barua on 26/7/25.
//

import Foundation

struct Reminder: Identifiable {
  let id = UUID()
  var title: String
  var isCompleted = false
}


extension Reminder {
  static let samples = [
    Reminder(title: "Visit Brothel", isCompleted: true),
    Reminder(title: "Get STD"),
    Reminder(title: "Die"),
    Reminder(title: "Go to hell"),
  ]
}
