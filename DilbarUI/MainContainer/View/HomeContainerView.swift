
import SwiftUI

struct MainContainerView: View {

    @State private var showMenu = false
    @State private var selectedTab: Tab = .home

    var body: some View {
        ZStack(alignment: .leading) {

            TabView(selection: $selectedTab) {

                // HOME TAB WITH NAV BAR
                NavigationStack {
                    HomeView(viewModel: HomeViewModel())
                        .navigationBarTitleDisplayMode(.inline)
                        .toolbar {

                            // LEFT: MENU BUTTON
                            ToolbarItem(placement: .navigationBarLeading) {
                                Button {
                                    withAnimation {
                                        showMenu.toggle()
                                    }
                                } label: {
                                    Image(systemName: "line.3.horizontal")
                                        .font(.title2)
                                }
                            }

                            // CENTER: TITLE
                            ToolbarItem(placement: .principal) {
                                HStack(spacing: 6) {
                                    Image(systemName: "heart.fill")
                                        .foregroundColor(.pink)
                                    Text("Delbaram")
                                        .font(.headline)
                                        .fontWeight(.semibold)
                                }
                            }

                            // RIGHT: BELL BUTTON
                            ToolbarItem(placement: .navigationBarTrailing) {
                                Button {
                                    print("Bell tapped")
                                } label: {
                                    Image(systemName: "bell")
                                        .font(.title3)
                                }
                            }
                        }
                }
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                .tag(Tab.home)

                // OTHER TABS (NO NAV BAR NEEDED)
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
            .tint(.pink)

            // DIM BACKGROUND
            if showMenu {
                Color.black.opacity(0.35)
                    .ignoresSafeArea()
                    .onTapGesture {
                        withAnimation {
                            showMenu = false
                        }
                    }
            }

            // SIDE MENU
            SideMenuView(showMenu: $showMenu)
                .frame(width: 280)
                .offset(x: showMenu ? 0 : -280)
                .animation(.easeInOut(duration: 0.25), value: showMenu)
        }
    }
}
#Preview {
    SideMenuView(showMenu: .constant(true))
        .environmentObject(AuthViewModel())
}
