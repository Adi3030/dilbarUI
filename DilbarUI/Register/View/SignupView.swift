//
//  SignupView.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 26/12/25.
//

import SwiftUI

struct SignupView: View {

    @StateObject private var viewModel = SignupViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {

                    // Profile Image
                    ZStack(alignment: .bottomTrailing) {
                        Image(systemName: "person.fill")
                            .resizable()
                            .frame(width: 90, height: 90)
                            .foregroundColor(.pink)
                            .padding()
                            .background(Color.white)
                            .clipShape(Circle())

                        Circle()
                            .fill(Color.pink)
                            .frame(width: 28, height: 28)
                            .overlay(
                                Image(systemName: "pencil")
                                    .foregroundColor(.white)
                                    .font(.caption)
                            )
                    }
                    .padding(.top, 16)

                    Text("Delbaram")
                        .font(.title2)
                        .fontWeight(.bold)

                    Text("Its Free, secure & only takes a minute")
                        .foregroundColor(.black)
                        .font(.subheadline)

                    // Two Fields Row
                    HStack {
                        FloatingTextField(title: "You are", text: $viewModel.youAre)

                        FloatingTextField(title: "Looking for a", text: $viewModel.lookingFor)

                    }

                    FloatingTextField(title: "Name", text: $viewModel.name)
                    FloatingTextField(title: "Select Country", text: $viewModel.country)

                    // Location
                    HStack {
                        FloatingTextField(title: "Current Location", text: $viewModel.location)

                        Button {
                            print("Location tapped")
                        } label: {
                            Image(systemName: "location.fill")
                                .foregroundColor(.pink)
                                .frame(width: 50, height: 50)
                                .background(Color.white)
                                .cornerRadius(10)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(Color.black)
                                )
                        }
                    }

                    // DOB
                    DatePicker(
                        "Date of Birth",
                        selection: $viewModel.dob,
                        displayedComponents: .date
                    )
                    .padding()
                    .frame(height: 52)
                    .background(Color.white)
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.black)
                    )

                    FloatingTextField(title: "Email", text: $viewModel.email)
                    FloatingTextField(title: "Phone", text: $viewModel.phone)

                    FloatingTextField(title: "Password", text: $viewModel.password)
                    FloatingTextField(title: "Confirm Password", text: $viewModel.confirmPassword)

                    // SIGN UP BUTTON
                    Button {
                        viewModel.signup()
                    } label: {
                        Text("Create Account")
                            .foregroundColor(.white)
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(viewModel.isFormValid ? Color.pink : Color.gray)
                            .cornerRadius(12)
                    }
                    .disabled(!viewModel.isFormValid)

                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 20)
            }
            .background(Color(hex: "#FDECEC"))
            // 🔥 NAVIGATION BAR SETUP
            .navigationTitle("Create Account")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {

                // RIGHT BUTTON
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Sign In") {
                        // navigate to login
                    }
                    .foregroundColor(.pink)
                }
            }
        }
    }
}

#Preview {
    SignupView()
}
