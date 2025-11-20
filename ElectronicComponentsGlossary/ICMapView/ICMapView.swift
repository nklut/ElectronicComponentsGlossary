import SwiftUI

struct ICMapView: View {
    
    
    @State private var componentName: String? = nil
    
    var body: some View {
        NavigationStack {
            ZStack{
                Image("ICOriginal")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                
                HStack {
                    ButtonView(
                        width: 80,
                        height: 80,
                        offsetX: 27,
                        offsetY: -15
                    ) {
                        componentName = "MCU"
                    }
                    
                    ButtonView(
                        width: 20,
                        height: 40,
                        offsetX: 76,
                        offsetY: 85
                    ) {
                        componentName = "Oscillator"
                    }
                }
                
            }
            .navigationDestination(item: $componentName) { componentName in
                    ComponentView(componentName: componentName)
            }
        }
    }
}

#Preview {
    ICMapView()
}
