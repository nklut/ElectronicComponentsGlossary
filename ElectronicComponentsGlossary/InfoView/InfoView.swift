
import SwiftUI

struct InfoView: View {
    
    let products = FrequencyProductSamples
    var titleOn: Bool
    var infoRowHeight: Double
    
    var body: some View {
        NavigationView {
            List(products) { product in
                NavigationLink(destination: InfoDetails(product: product)) {
                    InfoRow(product: product, infoRowHeight: infoRowHeight)
                }
            }
            .navigationTitle(titleOn ? "Frequency" : "")
        }
    }
}

#Preview {
    InfoView(titleOn: true, infoRowHeight: 50)
}

