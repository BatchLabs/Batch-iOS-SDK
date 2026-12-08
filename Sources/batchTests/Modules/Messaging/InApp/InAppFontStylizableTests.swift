//
//  BatchTests
//
//  Copyright © Batch.com. All rights reserved.
//

import Testing

@testable import Batch

struct InAppFontStylizableTests {
    /// Custom font overrides, as set by the developer, each with a distinct name.
    struct CustomFontStylizable: InAppFontStylizable {
        let fontSize: Int? = 18
        let fontOverride: UIFont? = UIFont(name: "Courier", size: 12)
        let fontBoldOverride: UIFont? = UIFont(name: "Courier-Bold", size: 12)
        let fontItalicOverride: UIFont? = UIFont(name: "Courier-Oblique", size: 12)
        let fontBoldItalicOverride: UIFont? = UIFont(name: "Courier-BoldOblique", size: 12)
    }

    let stylizable = CustomFontStylizable()
    let baseFont = UIFont.systemFont(ofSize: 12)

    @Test(arguments: [
        (UIFontDescriptor.SymbolicTraits.traitBold, "Courier-Bold"),
        (UIFontDescriptor.SymbolicTraits.traitItalic, "Courier-Oblique"),
        (UIFontDescriptor.SymbolicTraits([.traitBold, .traitItalic]), "Courier-BoldOblique"),
    ])
    func testCustomFontVariantMatchesTraits(traits: UIFontDescriptor.SymbolicTraits, expectedFontName: String) {
        let font = stylizable.fontVariant(forTraits: traits, font: baseFont)

        #expect(font.fontName == expectedFontName)
        #expect(font.pointSize == 18)
    }
}
