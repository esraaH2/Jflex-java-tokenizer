import java.io.*;

public class Main {
    public static void main(String[] args) throws IOException {
        Reader reader = new InputStreamReader(System.in);
        CleanLexer lexer = new CleanLexer(reader);
        while (lexer.yylex() != CleanLexer.YYEOF);
    }
}
