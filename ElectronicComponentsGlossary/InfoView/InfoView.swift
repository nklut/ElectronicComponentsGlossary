
import SwiftUI

struct InfoView: View {
    
    let products = FrequencyProductSamples
    var titleOn: Bool
    
    var body: some View {
        NavigationView {
            List(products) { product in
                NavigationLink(destination: InfoDetails(product: product)) {
                    InfoRow(product: product)
                }
            }
            .navigationTitle(titleOn ? "Frequency" : "")
        }
    }
}

#Preview {
    InfoView(titleOn: true)
}

