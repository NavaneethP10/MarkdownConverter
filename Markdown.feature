Feature: Markdown to HTML Conversion
  As a user of the Markdown Converter app
  I want to convert Markdown text to HTML
  So that I can generate valid HTML from simple Markdown syntax

  Scenario: Convert H1 heading
    Given I have the markdown text "# My Title"
    When I convert the markdown to HTML
    Then the output should be "<h1>My Title</h1>"

  Scenario: Convert H2 heading
    Given I have the markdown text "## My Subtitle"
    When I convert the markdown to HTML
    Then the output should be "<h2>My Subtitle</h2>"

  Scenario: Convert bold text
    Given I have the markdown text "**bold text**"
    When I convert the markdown to HTML
    Then the output should be "<p><strong>bold text</strong></p>"

  Scenario: Convert italic text
    Given I have the markdown text "*italic text*"
    When I convert the markdown to HTML
    Then the output should be "<p><em>italic text</em></p>"

  Scenario: Convert unordered list
    Given I have the markdown text:
      """
      * Item 1
      * Item 2
      """
    When I convert the markdown to HTML
    Then the output should be:
      """
      <ul>
      <li>Item 1</li>
      <li>Item 2</li>
      </ul>
      """

  Scenario: Convert heading followed by unordered list
    Given I have the markdown text:
      """
      # My Title
      * Item 1
      * Item 2
      """
    When I convert the markdown to HTML
    Then the output should be:
      """
      <h1>My Title</h1>
      <ul>
      <li>Item 1</li>
      <li>Item 2</li>
      </ul>
      """

  Scenario: Convert bold text inside a heading
    Given I have the markdown text "# **Bold Title**"
    When I convert the markdown to HTML
    Then the output should be "<h1><strong>Bold Title</strong></h1>"

  Scenario: Convert italic text inside a list item
    Given I have the markdown text "* *italic item*"
    When I convert the markdown to HTML
    Then the output should be:
      """
      <ul>
      <li><em>italic item</em></li>
      </ul>
      """

  Scenario: Convert mixed bold and italic in a paragraph
    Given I have the markdown text "This is **bold** and *italic* text"
    When I convert the markdown to HTML
    Then the output should be "<p>This is <strong>bold</strong> and <em>italic</em> text</p>"

  Scenario: Empty input produces empty output
    Given I have the markdown text ""
    When I convert the markdown to HTML
    Then the output should be ""
