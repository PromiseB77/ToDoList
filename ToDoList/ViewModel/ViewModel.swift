//
//  ViewModel.swift
//  ToDoList
//
//  Created by Promise Barua on 16/1/26.
//

import Foundation
import Combine

class ViewModel: ObservableObject {
    @Published var reminders: [Reminder] = []
    @Published var reminderToEdit: Reminder?
    @Published var editedTitle: String = ""
    
    init() {
        loadData()
    }
    
    func deleteReminder(at offsets: IndexSet) {
        reminders.remove(atOffsets: offsets)
        saveData()
    }

    func moveReminder(from source: IndexSet, to destination: Int) {
        reminders.move(fromOffsets: source, toOffset: destination)
        saveData()
    }
    
    func editReminder(_ reminder: Reminder) {
        if let index = reminders.firstIndex(where: {
            $0.id == reminder.id
        }) {
            reminders[index].title = editedTitle
        }
        reminderToEdit = nil
        saveData()
    }
    
    func add(_ reminder: Reminder) {
        reminders.append(reminder)
        saveData()
    }
    
    func saveData() {
        let url = FileStorage.fileURL(fileName: "reminder.json")

        do {
            let data = try JSONEncoder().encode(reminders)
            try data.write(to: url, options: [.atomic])
        } catch {
            print("Failed to save todos:", error)
        }
    }
    
    func loadData() {
        let url = FileStorage.fileURL(fileName: "reminder.json")

        guard let data = try? Data(contentsOf: url) else {
            return
        }

        reminders = (try? JSONDecoder().decode([Reminder].self, from: data)) ?? []
    }
}
