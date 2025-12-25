//
//  ContentView.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 25/12/25.
//
import SwiftUI

struct ContentView: View {

    @StateObject private var authVM = AuthViewModel()

    var body: some View {
        if authVM.isLoggedIn {
            MainContainerView()
                .environmentObject(authVM)   // 👈 MUST BE HERE
        } else {
            LoginView()
                .environmentObject(authVM)   // 👈 MUST BE HERE
        }
    }
}
