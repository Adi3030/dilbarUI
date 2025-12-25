//
//  Tab.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 18/12/25.
//
import SwiftUI

enum Tab {
    case home
    case chat
    case search
    case favourite
    case profile
}
struct ChatView: View {
    var body: some View {
        Text("Chat")
    }
}

struct SearchView: View {
    var body: some View {
        Text("Search")
    }
}

struct FavouriteView: View {
    var body: some View {
        Text("Favourite")
    }
}

struct ProfileView: View {
    var body: some View {
        Text("Profile")
    }
}
