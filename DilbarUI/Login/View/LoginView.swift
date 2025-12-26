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

    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        NavigationStack {   // 👈 REQUIRED
            VStack(spacing: 0) {

                // 🔹 Custom Navigation Bar
                HStack {
                    Spacer()
                    HStack(spacing: 6) {
                        Image(systemName: "heart.fill")
                            .foregroundColor(.pink)
                        Text("Delbaram")
                            .font(.headline)
                            .fontWeight(.semibold)
                    }

                    Spacer()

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

                        CustomTextField(
                            title: "UserName",
                            text: $username,
                            isSecure: false
                        )

                        CustomTextField(
                            title: "Password",
                            text: $password,
                            isSecure: true
                        )

                        HStack {
                            Spacer()
                            Button("Forgot Password") {}
                                .foregroundColor(.pink)
                        }

                        // Login Button
                        Button {
                            withAnimation {
                                authVM.isLoggedIn = true
                            }
                        } label: {
                            Text("Stay Logged In")
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 52)
                                .background(Color.pink)
                                .cornerRadius(12)
                        }

                        // 🔥 SIGN UP NAVIGATION
                        HStack {
                            Text("Don't have an account yet?")
                            NavigationLink {
                                SignupView()   // 👈 NAVIGATE
                            } label: {
                                Text("Sign Up")
                                    .foregroundColor(.pink)
                                    .fontWeight(.semibold)
                            }
                        }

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
}


#Preview {
    LoginView()
}
