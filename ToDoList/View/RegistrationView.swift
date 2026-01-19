//
//  RegistrationView.swift
//  ToDoList
//
//  Created by Promise Barua on 19/1/26.
//

import SwiftUI

struct RegistrationView: View {
    @State var name = ""
    @State var phoneNumber = ""
    @State var email = ""
    @State var password = ""
    @State var address = ""
    @State var confirmPassword = ""
    @StateObject private var viewModel = RegistrationViewModel()

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("User Information")) {
                    TextField("Name", text: $name)
                        .textInputAutocapitalization(.words)
                    TextField("Phone Number", text: $phoneNumber)
                        .keyboardType(.phonePad)
                    TextField("Email", text: $email)
                        .keyboardType(.phonePad)
                    TextField("Address", text: $address)
                        .keyboardType(.phonePad)
                }

                Section(header: Text("Security")) {
                    TextField("Password", text: $password)
                    TextField("Confirm Password", text: $confirmPassword)
                }

//                if let error = viewModel.errorMessage {
//                    Text(error)
//                        .foregroundColor(.red)
//                }

                Button("Register") {
                    let user = User(
                        name: name,
                        phoneNumber: phoneNumber,
                        email: email,
                        address: address,
                        password: password
                    )
                    viewModel.register(user: user)
                }
                .frame(maxWidth: .infinity, alignment: .center)
            }
            .navigationTitle("Register")
            .alert("Success", isPresented: $viewModel.isRegistered) {
                Button("OK") { }
            } message: {
                Text("Registration completed successfully 🎉")
            }
        }
    }
}

#Preview {
    RegistrationView()
}
