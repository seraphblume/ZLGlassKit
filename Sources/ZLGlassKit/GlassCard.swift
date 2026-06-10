import SwiftUI

/// A reusable container that presents its content on an iOS 26
/// Liquid Glass surface.
///
/// ```swift
/// GlassCard {
///     Text("Hello, Glass")
/// }
/// ```
public struct GlassCard<Content: View>: View {
    private let cornerRadius: CGFloat
    private let content: Content

    public init(cornerRadius: CGFloat = 24, @ViewBuilder content: () -> Content) {
        self.cornerRadius = cornerRadius
        self.content = content()
    }

    public var body: some View {
        content
            .padding(20)
            .glassEffect(
                .regular,
                in: RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
            )
    }
}
