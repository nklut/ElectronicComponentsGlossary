import SwiftUI

struct ComponentView: View {
    
    let componentName: String

    var body: some View {
        ScrollView{
            VStack {
                if componentName == Components.oscillator.rawValue {
                    Image("frequencyImg")
                        .resizable()
                        .frame(width: 200, height: 200)
                } else if componentName == Components.mcu.rawValue {
                    Image("MCU")
                        .resizable()
                        .frame(width: 200, height: 200)
                } else {
                    Text("Unknown picture")
                }
                
                Text(componentName)
                    .font(.title)
                    .bold()
                    .padding(.bottom)
                
                HStack {
                    if componentName == Components.oscillator.rawValue {
                        Text(oscillatorDescription)
                            .font(.system(size: 20, weight: .regular))
                            .padding(.leading, 16)
                    } else if componentName == Components.mcu.rawValue {
                        Text(MCUDescription)
                            .font(.system(size: 20, weight: .regular))
                            .padding(.leading, 16)
                            .padding(.trailing, 16)
                            .multilineTextAlignment(.leading)
                    } else {
                        Text("Unknown component")
                            .font(.system(size: 20, weight: .regular))
                            .padding(.leading, 12)
                    }
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    ComponentView(componentName: "MCU")
}
