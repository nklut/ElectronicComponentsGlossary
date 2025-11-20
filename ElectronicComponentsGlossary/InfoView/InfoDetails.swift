
import SwiftUI

struct InfoDetails: View {
    let product: FrequencyProduct
    
    var body: some View {
        
        ScrollView {
            VStack {
                product.image
                    .resizable()
                    .scaledToFill()
                    .clipShape(Circle())
                    .frame(width: 200, height: 200)
                    .padding(.top, 16)
                
                Text(product.partnumber)
                    .font(.largeTitle)
                    .bold()
                
                Text(product.type.rawValue)
                    .font(.title)
                
                Text("Sample parametrics")
                    .padding(.top, 16)
                    .font(.largeTitle)
                    .padding(.bottom, 5)
                
                HStack {
                    Text("Frequency:")
                        .padding(.leading, 16)
                    Text(String(product.frequency)+"MHz")
                    Spacer()
                }
                
                HStack {
                    Text("Stability:")
                        .padding(.leading, 16)
                    Text(String(product.stability) + "ppm")
                    Spacer()
                }
                
                HStack {
                    Text("Temperature:")
                        .padding(.leading, 16)
                    Text(product.temperatureRange.rawValue)
                    Spacer()
                }
                
                HStack {
                    Text("Package:")
                        .padding(.leading, 16)
                    Text(product.package.rawValue + "mm")
                    Spacer()
                }
                Spacer()
            }
        }
    }
}

#Preview {
    InfoDetails(product: FrequencyProductSamples.first!)
}
