//
//  SignupViewModel.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 26/12/25.
//

import SwiftUI
import Combine

final class SignupViewModel: ObservableObject {

    // MARK: - Form Fields
    @Published var youAre: String = ""
    @Published var lookingFor: String = ""
    @Published var name: String = ""
    @Published var country: String = ""
    @Published var location: String = ""
    @Published var dob: Date = Date()
    @Published var email: String = ""
    @Published var phone: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""

    // MARK: - Validation
    var isFormValid: Bool {
        !name.isEmpty &&
        !email.isEmpty &&
        !password.isEmpty &&
        password == confirmPassword
    }

    func signup() {
        print("Signup tapped")
        print("Name:", name)
        print("Email:", email)
    }
}
