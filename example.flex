%%
%class CleanLexer
%unicode
%public
%function yylex
%type int

%%

// Keywords
"int"           { System.out.println("KEYWORD: " + yytext()); return 1; }
"if"            { System.out.println("KEYWORD: " + yytext()); return 1; }
"else"          { System.out.println("KEYWORD: " + yytext()); return 1; }
"for"           { System.out.println("KEYWORD: " + yytext()); return 1; }
"while"         { System.out.println("KEYWORD: " + yytext()); return 1; }
"System"        { System.out.println("CLASS: " + yytext()); return 1; }
"out"           { System.out.println("FIELD: " + yytext()); return 1; }
"println"       { System.out.println("METHOD: " + yytext()); return 1; }

// Literals
[0-9]+          { System.out.println("NUMBER: " + yytext()); return 1; }

// Identifiers
[a-zA-Z_][a-zA-Z0-9_]*   { System.out.println("IDENTIFIER: " + yytext()); return 1; }

// Operators
"="            { System.out.println("ASSIGN: ="); return 1; }
"+"            { System.out.println("OPERATOR: +"); return 1; }
"-"            { System.out.println("OPERATOR: -"); return 1; }
"*"            { System.out.println("OPERATOR: *"); return 1; }
"/"            { System.out.println("OPERATOR: /"); return 1; }

// Symbols
";"            { System.out.println("SEMICOLON: ;"); return 1; }
"("            { System.out.println("LPAREN: ("); return 1; }
")"            { System.out.println("RPAREN: )"); return 1; }
"{"            { System.out.println("LBRACE: {"); return 1; }
"}"            { System.out.println("RBRACE: }"); return 1; }

// Whitespace (ignored)
[ \t\r\n]+     { /* skip whitespace */ }

// Catch-all for unrecognized characters
.               { System.out.println("UNKNOWN: " + yytext()); return 1; }
