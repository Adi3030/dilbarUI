//
//  OnlineSection.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 18/12/25.
//
import SwiftUI

struct OnlineUsersView: View {

    let users: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text("Online")
                    .font(.headline)

                Spacer()

                Button("View All") {}
                    .foregroundColor(.pink)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(users, id: \.self) { url in
                        UserCardView(imageURL: url)
                    }
                }
            }
        }
        .padding()
    }
}
