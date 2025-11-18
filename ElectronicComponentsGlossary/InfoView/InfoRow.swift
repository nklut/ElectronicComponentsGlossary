
import SwiftUI

struct InfoRow: View {
    let product: FrequencyProduct
    var infoRowHeight: Double
    
    var body: some View {
        HStack {
            product.image
                .resizable()
                .scaledToFill()
                .clipShape(Circle())
                .frame(width: 60, height: 60)
                .padding(.leading, 16)
            Spacer()
            VStack{
                Text(product.partnumber)
                    .font(.title)
                Text(product.type.rawValue)
                    .font(.title)
            }
            Spacer()
        }
        .frame(height: infoRowHeight)
    }
}

#Preview {
    InfoRow(product: FrequencyProductSamples.first!, infoRowHeight: 50)
}
