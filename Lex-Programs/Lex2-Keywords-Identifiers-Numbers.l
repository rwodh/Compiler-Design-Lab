/*Lex program to recognize identifiers, keywords, numbers*/  
/* Definitions Section*/  
%{  
#include<stdio.h>  
%}  
  
/* Rules Section*/  
%%  
auto|break|case|char|const|continue|default|do|double|else|enum|extern|float|for|goto|if|int|long|register|return|short|signed|sizeof|static|struct|switch|typedef|union|unsigned|void|volatile|while {printf("Keyword: %s\n", yytext);}  
[a-zA-Z_][a-zA-Z0-9_]* {printf("Identifier: %s\n", yytext);}  
[0-9]+ {printf("Number: %s\n", yytext);}  
.|\n ;  
%%  
  
int main() {  
    printf("Enter statement: ");  
    yylex();  
}  
int yywrap() {  
    return 1;  
}