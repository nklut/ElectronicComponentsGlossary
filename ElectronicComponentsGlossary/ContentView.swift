import SwiftUI

struct ContentView: View {
    
    //@State private var titleOn = true
    @AppStorage("titleOn") private var titleOn: Bool = true
    @AppStorage("infoRowHeight") private var infoRowHeight: Double = 60.0
    
    var body: some View {
        TabView {
            InfoView(titleOn: titleOn, infoRowHeight: infoRowHeight)
                .tabItem {
                    Label("Info", systemImage: "info.circle")
                }
            McuMapView()
                .tabItem {
                    Label("Hello", systemImage: "bookmark.slash")
                }
            SettingsView(titleOn: $titleOn, infoRowHeight: $infoRowHeight)
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
        }
    }
}

#Preview {
    ContentView()
}
