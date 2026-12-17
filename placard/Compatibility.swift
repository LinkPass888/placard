import SwiftUI

/// iOS 26 introduced the Liquid Glass materials; earlier systems fall back to
/// the thin material so the layout and contrast stay the same.
extension View {
    @ViewBuilder
    func placardGlass<S: Shape>(in shape: S) -> some View {
        if #available(iOS 26.0, *) {
            glassEffect(.regular, in: shape)
        } else {
            background(.ultraThinMaterial, in: shape)
        }
    }

    @ViewBuilder
    func placardProminentButton() -> some View {
        if #available(iOS 26.0, *) {
            buttonStyle(.glassProminent)
        } else {
            buttonStyle(.borderedProminent)
        }
    }
}
