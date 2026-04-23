//
//  ContentView.swift
//  MarkdownConverter
//
//  Created by P10 on 23/04/26.
//

import SwiftUI

/// The main view for the Markdown Converter app.
/// Provides a vertical layout with a Markdown input area, a convert button, and an HTML output area.
/// Responsive to all screen sizes.
struct ContentView: View {
    @State private var markdown: String = ""
    @State private var htmlOutput: String = ""
    private let service = MarkdownService()

    var body: some View {
        VStack(spacing: 12) {
            VStack(alignment: .leading) {
                Text("Markdown")
                    .font(.headline)
                TextEditor(text: $markdown)
                    .font(.system(.body, design: .monospaced))
                    .frame(maxWidth: .infinity)
                    .padding(4)
            }
            .frame(maxHeight: .infinity)

            Button("Convert to HTML") {
                htmlOutput = service.convertToHTML(markdown)
            }
            .buttonStyle(.borderedProminent)

            VStack(alignment: .leading) {
                Text("HTML Output")
                    .font(.headline)
                ScrollView {
                    Text(htmlOutput)
                        .font(.system(.body, design: .monospaced))
                        .textSelection(.enabled)
                        .frame(maxWidth: .infinity, alignment: .topLeading)
                        .padding(8)
                }
            }
            .frame(maxHeight: .infinity)
        }
        .padding()
        .frame(minWidth: 300, idealWidth: 600, maxWidth: .infinity,
               minHeight: 300, idealHeight: 600, maxHeight: .infinity)
        .frame(minWidth: 500, minHeight: 500)
    }
}

#Preview {
    ContentView()
}
