//
//  ContentView.swift
//  ToDoList
//
//  Created by Promise Barua on 26/7/25.
//

import SwiftUI

struct ContentView: View {
    @State private var showRegistration = false
    @StateObject var viewModel = ViewModel()
    @State private var isAddReminderDialogPresented = false

    private func presentAddReminderView() {
        isAddReminderDialogPresented.toggle()
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach($viewModel.reminders) { $reminder in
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
                            viewModel.reminderToEdit = reminder
                            viewModel.editedTitle = reminder.title
                        } label: {
                            Label("Edit", systemImage: "pencil")
                        }
                        .tint(.blue)

                        Button(role: .destructive) {
                            if let index = viewModel.reminders.firstIndex(where: {
                                $0.id == reminder.id
                            }) {
                                viewModel.reminders.remove(at: index)
                            }
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
                .onDelete(perform: viewModel.deleteReminder)
                .onMove(perform: viewModel.moveReminder)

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
                    viewModel.add(reminder)
                }
            }
            .sheet(item: $viewModel.reminderToEdit) { item in
                EditReminderView(editedTitle: $viewModel.editedTitle) {
                    viewModel.editReminder(item)
                }
            }
        }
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
