# HtmlAnalyzer

## Description
A Java program that fetches an HTML page from a given URL and extracts the text content from the deepest level of the HTML structure.

## Requirements
- JDK 17

## Compilation
To compile the program, run the following command in the directory containing `HtmlAnalyzer.java`:
```bash
javac HtmlAnalyzer.java HtmlLoader.java HtmlParser.java
```

## Execution
To run the program, use the command:
```bash
java HtmlAnalyzer <URL>
```

Example:
```bash
java HtmlAnalyzer http://hiring.axreng.com/internship/example1.html
```

## Output
The program outputs:
- The text at the deepest level.
- "malformed HTML" if the HTML structure is invalid.
- "URL connection error" if the URL cannot be accessed.
