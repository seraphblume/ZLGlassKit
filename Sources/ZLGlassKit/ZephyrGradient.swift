import SwiftUI

/// Brand gradients for ZepheniaLabs UI.
public extension ShapeStyle where Self == LinearGradient {

    /// The "Zephyr Flow" brand gradient: deep teal → azure → violet,
    /// running from the top-leading to the bottom-trailing corner.
    static var zephyrFlow: LinearGradient {
        LinearGradient(
            colors: [
                Color(red: 0.10, green: 0.42, blue: 0.46),
                Color(red: 0.20, green: 0.55, blue: 0.78),
                Color(red: 0.45, green: 0.35, blue: 0.80)
            ],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}
