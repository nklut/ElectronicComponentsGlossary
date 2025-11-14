
import SwiftUI

struct SettingsView: View {
    
    @State private var soundsEnabled = false
    @State private var brightness: Double = 50.0
    @State private var unitsType = "Metric"
    let units = ["Metric", "Imperial"]
    
    var body: some View {
        Form{
            Section {
                VStack {
                    Toggle("Notification sounds", isOn: $soundsEnabled)
                }
                
            }
            Section {
                VStack{
                    Text("Units")
                    Picker("Select Option", selection: $unitsType) {
                        ForEach(units, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
            }
            Section {
                VStack{
                    Text("Brightness: \(Int(brightness))")
                    Slider(value: $brightness, in: 0...100)
                }
            }
        }
    }
}

#Preview {
    SettingsView()
}
