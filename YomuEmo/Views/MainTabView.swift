import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                HomeView(selectedTab: $selectedTab)
            }
            .tabItem {
                Image(systemName: "book.fill")
                Text("ホーム")
            }
            .tag(0)

            NavigationStack {
                WorksListView()
            }
            .tabItem {
                Image(systemName: "text.book.closed.fill")
                Text("作品")
            }
            .tag(1)

            NavigationStack {
                CollectionView()
            }
            .tabItem {
                Image(systemName: "bookmark.fill")
                Text("ことば帳")
            }
            .tag(2)

            NavigationStack {
                ProfileView()
            }
            .tabItem {
                Image(systemName: "person.fill")
                Text("マイページ")
            }
            .tag(3)
        }
        .tint(DS.Colors.accentLavender)
        .toolbarBackground(DS.Colors.bgSecondary.opacity(0.94), for: .tabBar)
        .toolbarBackground(.visible, for: .tabBar)
        .onChange(of: selectedTab) { _, _ in
            Haptics.selection()
        }
    }
}

#Preview {
    MainTabView()
}
