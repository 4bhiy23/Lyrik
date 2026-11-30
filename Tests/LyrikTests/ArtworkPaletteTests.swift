import AppKit
import Testing
@testable import Lyrik

@Test @MainActor
func grayscaleArtworkHasNoTint() throws {
    let palette = try #require(ArtworkPalette.extract(from: cover(filledWith: .white)))
    #expect(palette.accent == nil)
    #expect(palette.background.brightnessComponent < 0.3)
}

@Test @MainActor
func colorfulArtworkKeepsItsTint() throws {
    let palette = try #require(ArtworkPalette.extract(from: cover(filledWith: .red)))
    let accent = try #require(palette.accent)
    #expect(min(accent.hueComponent, 1 - accent.hueComponent) < 0.05)
    #expect(accent.saturationComponent > 0.5)
}

@MainActor
private func cover(filledWith color: NSColor) -> NSImage {
    NSImage(size: NSSize(width: 32, height: 32), flipped: false) { rect in
        color.setFill()
        rect.fill()
        return true
    }
}
