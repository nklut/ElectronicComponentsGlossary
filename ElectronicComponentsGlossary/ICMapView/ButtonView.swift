import SwiftUI

struct ButtonView: View {
    let width: CGFloat
    let height: CGFloat
    let offsetX: CGFloat
    let offsetY: CGFloat
    let action: () -> Void

    @State private var animate = false

    var body: some View {
        Button(action: action) {
            ZStack {
                Color.white.opacity(0.0001)
                Rectangle()
                    .fill(Color.blue.opacity(0.5))
                    .frame(width: width * 0.8, height: height * 0.8)
                    .scaleEffect(animate ? 1.2 : 1.0)
                    .opacity(animate ? 0.2 : 0.9)
            }
            .frame(width: width, height: height)
            .contentShape(Rectangle())
        }
        .offset(x: offsetX, y: offsetY)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.2).repeatForever(autoreverses: true)) {
                animate = true
            }
        }
    }
}
