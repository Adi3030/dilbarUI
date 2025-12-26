//
//  SideMenuView 2.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 21/12/25.
//

import SwiftUI

struct SideMenuView: View {

    @Binding var showMenu: Bool
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {

            // Profile
            HStack(spacing: 12) {
                Image("female-worker")
                    .resizable()
                    .frame(width: 50, height: 50)
                    .clipShape(Circle())

                VStack(alignment: .leading) {
                    Text("Naina")
                        .font(.headline)
                    Text("Muzaffarnagar, Ne...")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            .padding(.top, 50)

            Divider()

            MenuRow(icon: "house", title: "Home")
            MenuRow(icon: "message", title: "Chat")
            MenuRow(icon: "magnifyingglass", title: "Search")
            MenuRow(icon: "heart", title: "Favourite")
            MenuRow(icon: "person", title: "Profile")

            Spacer()

            Button("Upgrade Now") {}
                .frame(maxWidth: .infinity)
                .padding(10)
                .background(Color.pink)
                .foregroundColor(.white)
                .cornerRadius(12)

            // 🔥 LOGOUT BUTTON
            Button("Logout") {
                withAnimation {
                    showMenu = false
                    authVM.isLoggedIn = false   // 👈 SWITCH TO LOGIN
                }
            }
            .frame(maxWidth: .infinity)
            .padding(10)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.pink)
            )
            .foregroundColor(.pink)
        }
        .padding()
        .background(Color(hex: "#FDECEC"))
        .edgesIgnoringSafeArea(.vertical)
    }
}

 
#Preview {
    SignupView()
}

