import java.io.IOException;

public class HtmlAnalyzer {
    public static void main(String[] args) {
        if (args.length == 0) return;

        String url = args[0];
        
        try {
            HtmlLoader loader = new HtmlLoader();
            String htmlContent = loader.load(url);
            
            HtmlParser parser = new HtmlParser();
            String result = parser.findDeepestText(htmlContent);
            
            System.out.println(result);
            
        } catch (IOException e) {
            System.out.println("URL connection error");
        }
    }
}
