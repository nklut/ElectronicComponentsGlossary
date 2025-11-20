import SwiftUI

struct ContentView: View {
    
    //@State private var titleOn = true
    @AppStorage("titleOn") private var titleOn: Bool = true
    @AppStorage("infoRowHeight") private var infoRowHeight: Double = 60.0
    
    @State private var componentName: String = "MCU"
    
    var body: some View {
        TabView {
            InfoView(titleOn: titleOn, infoRowHeight: infoRowHeight)
                .tabItem {
                    Label("Info", systemImage: "info.circle")
                }
            ICMapView()
                .tabItem {
                    Label("IC Map", systemImage: "cpu")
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
