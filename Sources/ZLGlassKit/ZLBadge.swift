import SwiftUI

/// A compact ZepheniaLabs identity badge: the "ZL" monogram on the
/// Zephyr Flow gradient, finished with a soft glass rim and shadow.
///
/// ```swift
/// ZLBadge(size: 56)
/// ```
public struct ZLBadge: View {
    private let size: CGFloat

    public init(size: CGFloat = 44) {
        self.size = size
    }

    public var body: some View {
        let shape = RoundedRectangle(cornerRadius: size * 0.28, style: .continuous)

        Text("ZL")
            .font(.system(size: size * 0.42, weight: .bold, design: .rounded))
            .foregroundStyle(.white)
            .kerning(size * 0.01)
            .frame(width: size, height: size)
            .background(.zephyrFlow, in: shape)
            .overlay(
                shape.strokeBorder(.white.opacity(0.35), lineWidth: max(1, size * 0.02))
            )
            .overlay(
                // Soft top highlight for a glassy sheen.
                shape
                    .fill(
                        LinearGradient(
                            colors: [.white.opacity(0.30), .clear],
                            startPoint: .top,
                            endPoint: .center
                        )
                    )
                    .blendMode(.softLight)
            )
            .shadow(color: .black.opacity(0.25), radius: size * 0.12, x: 0, y: size * 0.06)
            .accessibilityLabel("ZepheniaLabs")
    }
}

#Preview {
    ZLBadge(size: 72)
        .padding()
}
