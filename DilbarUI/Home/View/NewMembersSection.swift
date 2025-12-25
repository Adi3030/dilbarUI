//
//  NewMembersSection.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 18/12/25.
//

import SwiftUI
struct NewMembersView: View {

    let members: [String]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text("New Members")
                    .font(.headline)

                Spacer()

                Button("View All") {}
                    .foregroundColor(.pink)
            }

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(members, id: \.self) { url in
                        UserCardView(imageURL: url)
                    }
                }
            }
        }
        .padding()
    }
}


