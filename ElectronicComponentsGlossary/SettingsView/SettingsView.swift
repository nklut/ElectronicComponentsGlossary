
import SwiftUI

struct SettingsView: View {
    
    @Environment(\.colorScheme) var colorScheme
    
    @State private var soundsEnabled = false
    @State private var brightness: Double = 50.0
    @State private var unitsType = "Metric"
    @State private var isChanging: Bool = false
    
    @Binding var titleOn: Bool
    @Binding var infoRowHeight: Double
    
    let units = ["Metric", "Imperial"]
    
    var body: some View {
        Form {
            Section {
                Text("Current Color Sheme: \(colorScheme)")
            }
            
            Section {
                Toggle("InfoView Title: \(titleOn ? "On" : "Off")", isOn: $titleOn)
            }
            
            Section{
                Toggle("Notification sounds", isOn: $soundsEnabled)
            }
            
            Section {
                VStack {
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
                VStack {
                    Text("Row height: \(Int(infoRowHeight))")
                    Slider(
                        value: $infoRowHeight,
                        in: 50...80,
                        onEditingChanged: { editing in
                            isChanging = editing
                        }
                    )
                }
            }
            
            Section {
                if isChanging{
                    InfoRow(product: FrequencyProduct1, infoRowHeight: infoRowHeight)
                }
            }
        }
    }
}

#Preview {
    SettingsView(titleOn: .constant(true), infoRowHeight: .constant(60))
}
