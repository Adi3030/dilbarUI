//
//  HomeViewModel.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 18/12/25.
//
import SwiftUI
import Combine
final class HomeViewModel: ObservableObject {

    @Published var latestPhotos = [
        "https://picsum.photos/200/300",
        "https://picsum.photos/201/300",
        "https://picsum.photos/202/300",
        "https://picsum.photos/200/300",
        "https://picsum.photos/201/300",
        "https://picsum.photos/202/300"
    ]

    @Published var onlineUsers = [
        "https://picsum.photos/200/300",
        "https://picsum.photos/201/300",
        "https://picsum.photos/202/300",
        "https://picsum.photos/200/300",
        "https://picsum.photos/201/300",
        "https://picsum.photos/202/300"
    ]

    @Published var newMembers = [
        "https://picsum.photos/220/300",
        "https://picsum.photos/221/300",
        "https://picsum.photos/200/300",
        "https://picsum.photos/201/300",
        "https://picsum.photos/202/300",
        "https://picsum.photos/200/300",
        "https://picsum.photos/201/300",
        "https://picsum.photos/202/300"
    ]
}
//extension Color {
//    init(hex: String) {
//        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
//        var int: UInt64 = 0
//        Scanner(string: hex).scanHexInt64(&int)
//        self.init(
//            red: Double((int >> 16) & 0xff) / 255,
//            green: Double((int >> 8) & 0xff) / 255,
//            blue: Double(int & 0xff) / 255
//        )
//    }
//}
 
