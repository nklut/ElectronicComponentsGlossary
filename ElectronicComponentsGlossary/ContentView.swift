import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            InfoView()
                .tabItem {
                    Label("Info", systemImage: "info.circle")
                }
            HelloView()
                .tabItem {
                    Label("Hello", systemImage: "bookmark.slash")
                }
            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
        }
    }

}

#Preview {
    ContentView()
}
