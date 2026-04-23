# Plan: Markdown to HTML Converter — SwiftUI macOS App

## Overview
Replace the default SwiftData template with a two-pane Markdown editor. A `MarkdownParser` handles conversion logic (H1, H2, bold, italics, unordered lists), `ContentView` provides a split input/output UI, and unit tests validate against acceptance criteria.

## Architecture

| Component | Responsibility |
|-----------|---------------|
| `MarkdownParser` | Standalone struct; converts Markdown string → HTML string |
| `ContentView` | Two-pane UI: left = Markdown input, right = HTML output |
| `MarkdownConverterApp` | App entry point; presents `ContentView` in a `WindowGroup` |
| Unit Tests | Validate each supported Markdown element and the combined test case |

## Supported Markdown Elements
- `# H1` → `<h1>…</h1>`
- `## H2` → `<h2>…</h2>`
- `**bold**` → `<strong>…</strong>`
- `*italic*` → `<em>…</em>`
- `* item` → `<ul><li>…</li></ul>` (consecutive list lines wrapped in single `<ul>`)

## Implementation Steps

### 1. Create `MarkdownParser.swift`
- Add to `MarkdownConverter/` group.
- Struct with `func convert(_ markdown: String) -> String`.
- Process line-by-line: detect `## ` (H2), `# ` (H1), `* ` (list item).
- Track list state to wrap consecutive `* ` lines in a single `<ul>`.
- Apply inline regex replacements for `**bold**` → `<strong>` and `*italic*` → `<em>`.
- Wrap remaining lines in `<p>` tags.

### 2. Rewrite `ContentView.swift`
- Remove all SwiftData/Item/NavigationSplitView code.
- Use `HSplitView` with:
  - Left: `TextEditor` bound to `@State var markdown: String`.
  - Right: `Text` displaying `MarkdownParser().convert(markdown)`.
- Reactively update on input changes.

### 3. Simplify `MarkdownConverterApp.swift`
- Remove SwiftData imports and `sharedModelContainer`.
- Present `ContentView()` in a plain `WindowGroup`.

### 4. Delete `Item.swift`
- No longer needed.

### 5. Write Unit Tests
Add tests in `MarkdownConverterTests.swift`:

| Test | Input | Expected Output |
|------|-------|-----------------|
| H1 | `# Title` | `<h1>Title</h1>` |
| H2 | `## Sub` | `<h2>Sub</h2>` |
| Bold | `**bold**` | `<p><strong>bold</strong></p>` |
| Italic | `*italic*` | `<p><em>italic</em></p>` |
| List | `* A\n* B` | `<ul>\n<li>A</li>\n<li>B</li>\n</ul>` |
| Combined | `# My Title\n* Item 1\n* Item 2` | `<h1>My Title</h1>\n<ul>\n<li>Item 1</li>\n<li>Item 2</li>\n</ul>` |

## Acceptance Test Case

**Input:**
```markdown
# My Title
* Item 1
* Item 2
```

**Expected Output:**
```html
<h1>My Title</h1>
<ul>
<li>Item 1</li>
<li>Item 2</li>
</ul>
```

## Further Considerations
- **HTML preview:** Optionally render HTML in a `WKWebView` via `NSViewRepresentable` in addition to raw text output.
- **Extended syntax:** Consider supporting `__bold__` and `_italic_` variants.
- **Nested elements:** Current scope keeps the parser simple — no bold inside headings/lists required.
