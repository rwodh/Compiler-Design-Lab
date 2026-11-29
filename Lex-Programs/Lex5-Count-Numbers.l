/*Lex program to count numbers*/  
/* Definitions Section*/  
%{  
#include<stdio.h>  
int pos = 0, neg = 0, frac = 0;  
%}  
  
/* Rules Section*/  
%%  
[+]?[0-9]+ {pos++;}  
[-][0-9]+ {neg++;}  
[+]?[0-9]*\.[0-9]+ {frac++;}  
[-][0-9]*\.[0-9]+ {frac++;}  
. ;  
\n {printf("Positive: %d, Negative: %d, Fractions: %d\n", pos, neg, frac);}  
%%  
  
int main() {  
    printf("Enter statement: ");  
    yylex();  
}  
int yywrap() {  
    return 1;  
}