//
//  MenuRow.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 21/12/25.
//
import SwiftUI

struct MenuRow: View {

    let icon: String
    let title: String

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .foregroundColor(.pink)
                .frame(width: 24)

            Text(title)
                .font(.system(size: 16, weight: .medium))

            Spacer()
        }
        .padding(.vertical, 8)
    }
}
