//
//  SecureOutlinedTextField.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 26/12/25.
//
import SwiftUI

struct SecureOutlinedTextField: View {

    let title: String
    @Binding var text: String

    var body: some View {
        SecureField(title, text: $text)
            .padding()
            .frame(height: 52)
            .background(Color.white)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.black)
            )
    }
}
