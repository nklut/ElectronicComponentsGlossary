
import SwiftUI

struct InfoView: View {
    
    let products = FrequencyProductSamples
    
    var body: some View {
        NavigationView {
            List(products) { product in
                NavigationLink(destination: InfoDetails(product: product)) {
                    InfoRow(product: product)
                }
            }
            .navigationTitle("Frequency")
        }
    }
}

#Preview {
    InfoView()
}

