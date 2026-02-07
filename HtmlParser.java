import java.util.Stack;

public class HtmlParser {
    
    public String findDeepestText(String htmlContent) {
        String[] lines = htmlContent.split("\n");
        Stack<String> tagStack = new Stack<>();
        
        int currentDepth = 0;
        int maxDepth = -1;
        String deepestText = "";
        
        for (String line : lines) {
            line = line.trim();
            if (line.isEmpty()) continue;

            if (isClosingTag(line)) {
                if (tagStack.isEmpty()) return "malformed HTML";
                
                String tagName = extractTagName(line);
                String expected = tagStack.pop();
                
                if (!expected.equals(tagName)) return "malformed HTML";
                
                currentDepth--;
                
            } else if (isOpeningTag(line)) {
                String tagName = extractTagName(line);
                tagStack.push(tagName);
                currentDepth++;
                
            } else {
                if (currentDepth > maxDepth) {
                    maxDepth = currentDepth;
                    deepestText = line;
                }
            }
        }

        if (!tagStack.isEmpty()) return "malformed HTML";
        
        return deepestText;
    }

    private boolean isClosingTag(String line) {
        return line.startsWith("</");
    }

    private boolean isOpeningTag(String line) {
        return line.startsWith("<");
    }

    private String extractTagName(String line) {
        int startIndex = line.startsWith("</") ? 2 : 1;
        return line.substring(startIndex, line.length() - 1);
    }
}
