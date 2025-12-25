//
//  UserCardView.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 18/12/25.
//

import SwiftUI
struct UserCardView: View {

    let imageURL: String

    var body: some View {
        ZStack(alignment: .topTrailing) {

            AsyncImage(url: URL(string: imageURL)) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 140, height: 180)
            .clipped()
            .cornerRadius(16)

            Image(systemName: "heart")
                .padding(8)
                .background(Color.white)
                .clipShape(Circle())
                .padding(8)
        }
    }
}

