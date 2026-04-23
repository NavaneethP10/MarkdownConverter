import Foundation

/// A service layer that provides Markdown-to-HTML conversion.
/// Wraps `MarkdownParser` and can be injected with a custom parser for testing.
class MarkdownService {
    private let parser: MarkdownParser

    /// Creates a new MarkdownService.
    ///
    /// - Parameter parser: The `MarkdownParser` instance to use. Defaults to a new `MarkdownParser()`.
    ///   Pass a custom instance for dependency injection in tests.
    init(parser: MarkdownParser = MarkdownParser()) {
        self.parser = parser
    }

    /// Converts a Markdown string to HTML using the underlying parser.
    ///
    /// - Parameter markdown: The raw Markdown text to convert.
    /// - Returns: The converted HTML string.
    func convertToHTML(_ markdown: String) -> String {
        return parser.convert(markdown)
    }
}
