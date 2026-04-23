//
//  MarkdownConverterTests.swift
//  MarkdownConverterTests
//
//  Created by P10 on 23/04/26.
//

import XCTest
@testable import MarkdownConverter

final class MarkdownConverterTests: XCTestCase {

    private var parser: MarkdownParser!

    override func setUp() {
        parser = MarkdownParser()
    }

    // MARK: - H1 Heading

    func testConvertH1Heading() {
        let result = parser.convert("# My Title")
        XCTAssertEqual(result, "<h1>My Title</h1>")
    }

    // MARK: - H2 Heading

    func testConvertH2Heading() {
        let result = parser.convert("## My Subtitle")
        XCTAssertEqual(result, "<h2>My Subtitle</h2>")
    }

    // MARK: - Bold

    func testConvertBoldText() {
        let result = parser.convert("**bold text**")
        XCTAssertEqual(result, "<p><strong>bold text</strong></p>")
    }

    // MARK: - Italics

    func testConvertItalicText() {
        let result = parser.convert("*italic text*")
        XCTAssertEqual(result, "<p><em>italic text</em></p>")
    }

    // MARK: - Unordered List

    func testConvertUnorderedList() {
        let result = parser.convert("* Item 1\n* Item 2")
        XCTAssertEqual(result, "<ul>\n<li>Item 1</li>\n<li>Item 2</li>\n</ul>")
    }

    // MARK: - Heading Followed by List (Acceptance Test)

    func testConvertHeadingFollowedByList() {
        let input = "# My Title\n* Item 1\n* Item 2"
        let expected = "<h1>My Title</h1>\n<ul>\n<li>Item 1</li>\n<li>Item 2</li>\n</ul>"
        XCTAssertEqual(parser.convert(input), expected)
    }

    // MARK: - Bold Inside Heading

    func testConvertBoldInsideHeading() {
        let result = parser.convert("# **Bold Title**")
        XCTAssertEqual(result, "<h1><strong>Bold Title</strong></h1>")
    }

    // MARK: - Italic Inside List Item

    func testConvertItalicInsideListItem() {
        let result = parser.convert("* *italic item*")
        XCTAssertEqual(result, "<ul>\n<li><em>italic item</em></li>\n</ul>")
    }

    // MARK: - Mixed Bold and Italic

    func testConvertMixedBoldAndItalic() {
        let result = parser.convert("This is **bold** and *italic* text")
        XCTAssertEqual(result, "<p>This is <strong>bold</strong> and <em>italic</em> text</p>")
    }

    // MARK: - Empty Input

    func testEmptyInputProducesEmptyOutput() {
        let result = parser.convert("")
        XCTAssertEqual(result, "")
    }

    // MARK: - Multiple Paragraphs

    func testPlainTextWrappedInParagraph() {
        let result = parser.convert("Hello world")
        XCTAssertEqual(result, "<p>Hello world</p>")
    }

    // MARK: - List Closes Before Next Element

    func testListClosesBeforeHeading() {
        let input = "* Item 1\n# Title"
        let expected = "<ul>\n<li>Item 1</li>\n</ul>\n<h1>Title</h1>"
        XCTAssertEqual(parser.convert(input), expected)
    }
}
