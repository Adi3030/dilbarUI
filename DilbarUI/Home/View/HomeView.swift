//
//  HomeView.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 18/12/25.
//
import SwiftUI

struct HomeView: View {

    @ObservedObject var viewModel: HomeViewModel

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {

                LatestPhotosView(photos: viewModel.latestPhotos)

                OnlineUsersView(users: viewModel.onlineUsers)

                NewMembersView(members: viewModel.newMembers)
            }
            .padding(.bottom) // 👈 space for tab bar
        }
        .background(Color(hex: "#FDECEC"))

    }
}
#Preview {
    HomeView(viewModel: HomeViewModel())
}
