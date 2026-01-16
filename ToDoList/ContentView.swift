//
//  ContentView.swift
//  ToDoList
//
//  Created by Promise Barua on 26/7/25.
//

import SwiftUI

struct ContentView: View {
    @State private var reminderToEdit: Reminder?
    @State private var editedTitle: String = ""

    @State private var reminders = Reminder.samples
    @State private var isAddReminderDialogPresented = false

    private func presentAddReminderView() {
        isAddReminderDialogPresented.toggle()
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach($reminders) { $reminder in
                    HStack {
                        Image(
                            systemName: reminder.isCompleted
                                ? "largecircle.fill.circle" : "circle"
                        )
                        .imageScale(.large)
                        .foregroundColor(.accentColor)
                        .onTapGesture {
                            reminder.isCompleted.toggle()
                        }

                        Text(reminder.title)
                    }
                    .swipeActions {
                        Button {
                            reminderToEdit = reminder
                            editedTitle = reminder.title
                        } label: {
                            Label("Edit", systemImage: "pencil")
                        }
                        .tint(.blue)

                        Button(role: .destructive) {
                            if let index = reminders.firstIndex(where: {
                                $0.id == reminder.id
                            }) {
                                reminders.remove(at: index)
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
                .onDelete(perform: deleteReminder)
                .onMove(perform: moveReminder)

            }
            .navigationTitle("Reminders")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }

                ToolbarItemGroup(placement: .bottomBar) {
                    Button(action: presentAddReminderView) {
                        HStack {
                            Image(systemName: "plus.circle.fill")
                            Text("New Reminder")
                        }
                    }
                    Spacer()
                }
            }
            .sheet(isPresented: $isAddReminderDialogPresented) {
                AddReminderView { reminder in
                    reminders.append(reminder)
                }
            }
            .sheet(item: $reminderToEdit) { editingReminder in
                EditReminderView(editedTitle: $editedTitle) {
                    if let index = reminders.firstIndex(where: {
                        $0.id == editingReminder.id
                    }) {
                        reminders[index].title = editedTitle
                    }
                    reminderToEdit = nil  // dismiss
                }
            }
        }
    }

    private func deleteReminder(at offsets: IndexSet) {
        reminders.remove(atOffsets: offsets)
    }

    private func moveReminder(from source: IndexSet, to destination: Int) {
        reminders.move(fromOffsets: source, toOffset: destination)
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationStack {
            ContentView()
                .navigationTitle("Reminders")
        }
    }
}
