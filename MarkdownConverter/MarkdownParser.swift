import Foundation

/// Parses Markdown text and converts it to HTML.
/// Supports H1, H2, bold, italics, and unordered lists.
class MarkdownParser {

    /// Converts a Markdown string to an HTML string.
    ///
    /// - Parameter markdown: The raw Markdown text to convert.
    /// - Returns: An HTML string with supported elements converted.
    ///
    /// **Logic:**
    /// - Splits input into lines and processes each sequentially.
    /// - Lines starting with `## ` become `<h2>`, `# ` become `<h1>`.
    /// - Lines starting with `* ` become `<li>` items; consecutive list items
    ///   are wrapped in a single `<ul>` block.
    /// - Non-empty lines that don't match a special pattern are wrapped in `<p>`.
    /// - Inline formatting (bold/italic) is applied within all elements.
    func convert(_ markdown: String) -> String {
        let lines = markdown.components(separatedBy: "\n")
        var result: [String] = []
        var inList = false

        for line in lines {
            // Close list if current line is not a list item
            if inList && !line.hasPrefix("* ") {
                result.append("</ul>")
                inList = false
            }

            if line.hasPrefix("## ") {
                let content = applyInlineFormatting(String(line.dropFirst(3)))
                result.append("<h2>\(content)</h2>")
            } else if line.hasPrefix("# ") {
                let content = applyInlineFormatting(String(line.dropFirst(2)))
                result.append("<h1>\(content)</h1>")
            } else if line.hasPrefix("* ") {
                if !inList {
                    result.append("<ul>")
                    inList = true
                }
                let content = applyInlineFormatting(String(line.dropFirst(2)))
                result.append("<li>\(content)</li>")
            } else if !line.trimmingCharacters(in: .whitespaces).isEmpty {
                let content = applyInlineFormatting(line)
                result.append("<p>\(content)</p>")
            }
        }

        if inList {
            result.append("</ul>")
        }

        return result.joined(separator: "\n")
    }

    /// Applies inline formatting to a text string, converting bold and italic Markdown syntax to HTML.
    ///
    /// - Parameter text: A single line or fragment of text to format.
    /// - Returns: The text with `**bold**` replaced by `<strong>` and `*italic*` replaced by `<em>`.
    ///
    /// **Logic:**
    /// - Bold (`**...**`) is processed first to avoid conflicts with the italic pattern.
    /// - Italic (`*...*`) is processed second, matching only remaining single-asterisk pairs.
    /// - Uses non-greedy regex matching to handle multiple occurrences per line.
    private func applyInlineFormatting(_ text: String) -> String {
        var result = text
        // Bold: **text**
        result = result.replacingOccurrences(
            of: "\\*\\*(.+?)\\*\\*",
            with: "<strong>$1</strong>",
            options: .regularExpression
        )
        // Italic: *text*
        result = result.replacingOccurrences(
            of: "\\*(.+?)\\*",
            with: "<em>$1</em>",
            options: .regularExpression
        )
        return result
    }
}
