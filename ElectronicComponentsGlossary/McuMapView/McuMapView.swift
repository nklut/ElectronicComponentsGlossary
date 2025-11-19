import SwiftUI

struct McuMapView: View {
    
    @State private var animate = false
    
    var body: some View {
        
        ZStack{
            
            Image("MCUOriginal")
                .resizable()
                .aspectRatio(contentMode: .fit)
            
            Rectangle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [.blue.opacity(0.9), .clear]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                // Highlight position
                .frame(width: 120, height: 80)
                .offset(x: 0, y: 0)
                .opacity(animate ? 0.9 : 0.1)
                .animation(
                    .easeInOut(duration: 0.8)
                    .repeatForever(autoreverses: true), value: animate
                )
        }
        .onAppear{
            animate = true
        }
    }
}

#Preview {
    McuMapView()
}
