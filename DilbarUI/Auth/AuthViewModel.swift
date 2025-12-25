//
//  AuthViewModel.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 25/12/25.
//

import SwiftUI
import Combine

class AuthViewModel: ObservableObject {
    @Published var isLoggedIn: Bool = true   // false → Login, true → App
}
