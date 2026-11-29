/*Lex program to detect pattern*/  
/* Definitions Section*/  
%{  
#include<stdio.h>  
int count = 0;  
%}  
  
/* Rules Section*/  
%%  
[A-Z][a-zA-Z0-9]*[a-z] {count++; printf("Pattern: %s\n", yytext);}  
. ;  
\n {printf("Total patterns: %d\n", count);}  
%%  
  
int main() {  
    printf("Enter string: ");  
    yylex();  
}  
int yywrap() {  
    return 1;  
}