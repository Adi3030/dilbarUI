//
//  FloatigFleid.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 26/12/25.
//

import SwiftUI

struct FloatingTextField: View {

    let title: String
    @Binding var text: String

    @FocusState private var isFocused: Bool

    var body: some View {
        ZStack(alignment: .leading) {

            // BORDER
            RoundedRectangle(cornerRadius: 10)
                .stroke(Color.black, lineWidth: 1)
                .frame(height: 52)

            // FLOATING LABEL
            Text(title)
                .foregroundColor(.black)
                .background(Color(hex: "#FDECEC")) // background to cover border
                .padding(.horizontal, 4)
                .scaleEffect((isFocused || !text.isEmpty) ? 0.8 : 1)
                .offset(
                    x: 16,
                    y: (isFocused || !text.isEmpty) ? -26 : 0
                )
                .animation(.easeOut(duration: 0.2), value: isFocused || !text.isEmpty)

            // TEXT FIELD
            TextField("", text: $text)
                .focused($isFocused)
                .padding(.horizontal, 16)
                .padding(.top, 6)
                .frame(height: 52)
        }
    }
}
 
