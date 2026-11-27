import Foundation

/// Which app gets the focus back when the panel closes.
///
/// When Squint drops back to `.accessory` after closing its panel, macOS hands
/// focus to the most recent *regular* app (one with a Dock icon). If the text
/// came from a menu-bar-only app, that app is skipped: another app takes focus
/// and its windows cover the one the user was working in, so it looks closed.
/// Squint therefore remembers the app that was in front when the panel opened
/// and gives the focus back to it on close.
enum FocusReturn {
    /// The app to remember as the panel opens: the one in front, unless that is
    /// Squint itself (the panel is shown again while Squint already has focus),
    /// in which case the app remembered earlier is kept.
    static func appToRemember<App: Equatable>(frontmost: App?, squint: App, remembered: App?) -> App? {
        guard let frontmost, frontmost != squint else { return remembered }
        return frontmost
    }

    /// Whether closing the panel should give the focus back to the remembered
    /// app. Only when Squint still has the focus (Esc, the close button): if the
    /// panel closes because the user clicked into another app, they stay there.
    /// Not while another Squint window (Settings) is open, which keeps the focus.
    static func shouldHandBack(squintIsActive: Bool, otherSquintWindowOpen: Bool, rememberedAppIsRunning: Bool) -> Bool {
        squintIsActive && !otherSquintWindowOpen && rememberedAppIsRunning
    }
}
