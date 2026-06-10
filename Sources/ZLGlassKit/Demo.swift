import SwiftUI

/// A small gallery that demonstrates the components against a colorful
/// backdrop, so the Liquid Glass has something to refract.
public struct ZLGlassKitDemo: View {
    public init() {}

    public var body: some View {
        ZStack {
            backdrop

            GlassEffectContainer(spacing: 20) {
                VStack(spacing: 20) {
                    header

                    GlassCard {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Liquid Glass")
                                .font(.headline)
                            Text("A reusable GlassCard wraps any content on an iOS 26 glass surface.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    GlassCard(cornerRadius: 28) {
                        HStack(spacing: 14) {
                            ZLBadge(size: 40)
                            Text("Components compose cleanly inside the container.")
                                .font(.subheadline)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding(24)
            }
        }
    }

    private var header: some View {
        HStack(spacing: 14) {
            ZLBadge(size: 56)
            VStack(alignment: .leading, spacing: 2) {
                Text("ZepheniaLabs")
                    .font(.title3.weight(.semibold))
                Text("ZLGlassKit")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            Spacer()
        }
    }

    private var backdrop: some View {
        LinearGradient(
            colors: [
                Color(red: 0.06, green: 0.10, blue: 0.20),
                Color(red: 0.12, green: 0.30, blue: 0.42),
                Color(red: 0.30, green: 0.18, blue: 0.45)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}

#Preview {
    ZLGlassKitDemo()
}
