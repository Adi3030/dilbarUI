//
//  LoginView.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 25/12/25.
//

import SwiftUI

struct LoginView: View {

    @State private var username: String = ""
    @State private var password: String = ""

    // For switching to Home after login
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        VStack(spacing: 0) {

            // 🔹 Custom Navigation Bar
            HStack {
                Button {
                    // back action if needed
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.title3)
                        .foregroundColor(.black)
                }

                Spacer()

                HStack(spacing: 6) {
                    Image(systemName: "heart.fill")
                        .foregroundColor(.pink)
                    Text("Delbaram")
                        .font(.headline)
                        .fontWeight(.semibold)
                }

                Spacer()

                // Balance center title
                Color.clear
                    .frame(width: 24, height: 24)
            }
            .padding()
            .background(Color.white)

            // 🔹 Content
            ScrollView {
                VStack(spacing: 24) {

                    Text("Login to your account")
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding(.top, 24)

                    // Username
                    CustomTextField(
                        title: "UserName",
                        text: $username,
                        isSecure: false
                    )

                    // Password
                    CustomTextField(
                        title: "Password",
                        text: $password,
                        isSecure: true
                    )

                    // Forgot Password
                    HStack {
                        Spacer()
                        Button("Forgot Password") {
                            print("Forgot Password tapped")
                        }
                        .font(.subheadline)
                        .foregroundColor(.pink)
                    }

                    // Login Button
                    Button {
                        // Perform validation / API call here
                        withAnimation {
                            authVM.isLoggedIn = true
                        }
                    } label: {
                        Text("Stay Logged In")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(Color.pink)
                            .cornerRadius(12)
                    }
                    .padding(.top, 8)

                    // Sign Up
                    HStack {
                        Text("Don't have an account yet?")
                            .foregroundColor(.black)

                        Button("Sign Up") {
                            print("Sign Up tapped")
                        }
                        .foregroundColor(.pink)
                        .fontWeight(.semibold)
                    }
                    .padding(.top, 6)

                    Spacer(minLength: 40)
                }
                .padding(.horizontal, 20)
            }
            .background(Color(hex: "#FDECEC"))
        }
        .background(Color(hex: "#FDECEC"))
        .ignoresSafeArea(edges: .bottom)
    }
}

#Preview {
    LoginView()
}
