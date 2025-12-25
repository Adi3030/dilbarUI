//
//  MainTabViewModel.swift
//  DilbarUI
//
//  Created by Aditya Sharma on 18/12/25.
//

import SwiftUI
import Combine

final class MainTabViewModel: ObservableObject {
    @Published var selectedTab: Tab = .home
}
