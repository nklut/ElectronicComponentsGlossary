import SwiftUI

struct ContentView: View {
    
    @State private var titleOn = true
    
    var body: some View {
        TabView {
            InfoView(titleOn: titleOn)
                .tabItem {
                    Label("Info", systemImage: "info.circle")
                }
            HelloView()
                .tabItem {
                    Label("Hello", systemImage: "bookmark.slash")
                }
            SettingsView(titleOn: $titleOn)
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
        }
    }
}

#Preview {
    ContentView()
}
