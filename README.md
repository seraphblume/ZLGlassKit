# ZLGlassKit

A small SwiftUI component kit showcasing the **iOS 26 Liquid Glass** design system — a reusable `GlassCard` and the ZepheniaLabs `ZLBadge`, built on the `glassEffect` API and a shared brand gradient.

![swift](https://img.shields.io/badge/Swift-6.2-orange)
![platform](https://img.shields.io/badge/iOS-26%2B-blue)
![license](https://img.shields.io/badge/license-MIT-blue)
![dependencies](https://img.shields.io/badge/dependencies-none-brightgreen)

These components were generalized from the design system behind my SwiftUI apps and packaged as a clean, importable Swift Package — no third-party dependencies.

> **Screenshot:** <img width="880" height="1010" alt="ZLGlassKitPreview" src="https://github.com/user-attachments/assets/55a58803-8c4c-435f-ad28-d17e3d2592ba" />


## Requirements

- Xcode 26 or later
- iOS 26+ / macOS 26+ — the `glassEffect` and `GlassEffectContainer` APIs ship with the 2025 SDKs.

## Installation

Swift Package Manager — in Xcode, **File ▸ Add Package Dependencies…** with the repository URL, or in a `Package.swift`:

```swift
dependencies: [
    .package(url: "https://github.com/seraphblume/ZLGlassKit.git", branch: "main")
]
```

## Usage

```swift
import SwiftUI
import ZLGlassKit

struct ContentView: View {
    var body: some View {
        GlassCard {
            HStack {
                ZLBadge(size: 44)
                Text("Hello, Liquid Glass")
            }
        }
    }
}
```

The brand gradient is also exposed as a `ShapeStyle`, so it works anywhere a style is accepted:

```swift
RoundedRectangle(cornerRadius: 16).fill(.zephyrFlow)
```

## Components

- **`GlassCard`** — wraps any content on an iOS 26 Liquid Glass surface, with a configurable corner radius.
- **`ZLBadge`** — the ZepheniaLabs “ZL” monogram on the Zephyr Flow gradient, finished with a glass rim and soft shadow.
- **`.zephyrFlow`** — the shared brand gradient (deep teal → azure → violet), usable anywhere a `ShapeStyle` is accepted.
- **`ZLGlassKitDemo`** — a preview gallery showing the components grouped inside a `GlassEffectContainer`.

## License

MIT © Isael Ortega Martínez
