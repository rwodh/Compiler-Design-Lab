/*Lex program to identify comment*/  
/* Definitions Section*/  
%{  
#include<stdio.h>  
%}  
  
/* Rules Section*/  
%%  
"//".* {printf("It is a comment: %s\n", yytext);}  
"/\*"[^*]*"\*/" {printf("It is a comment: %s\n", yytext);}  
.* {printf("Not a comment: %s\n", yytext);}  
\n ;  
%%  
  
int main() {  
    printf("Enter line: ");  
    yylex();  
}  
int yywrap() {  
    return 1;  
}