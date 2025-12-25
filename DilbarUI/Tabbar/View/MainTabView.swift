//
//  MainTabView.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 18/12/25.
//

import SwiftUI
import Combine

struct MainTabView: View {
    
    @StateObject private var viewModel = MainTabViewModel()
    
    var body: some View {
        TabView(selection: $viewModel.selectedTab) {
            
            HomeView(viewModel: HomeViewModel())
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(Tab.home)
            
            ChatView()
                .tabItem {
                    Label("Chat", systemImage: "message")
                }
                .tag(Tab.chat)
            
            SearchView()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }
                .tag(Tab.search)
            
            FavouriteView()
                .tabItem {
                    Label("Favourite", systemImage: "heart")
                }
                .tag(Tab.favourite)
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
                .tag(Tab.profile)
        }
        .tint(.pink) // matches your UI
    }
}
#Preview {
    MainTabView()
}
