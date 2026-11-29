/*Lex program to count vowels and consonants*/
 
/* Definitions Section*/ 
%{ 
#include<stdio.h> 
int vowels = 0; 
int consonants = 0; 
%} 
/* Rules Section*/ 
%% 
[aeiouAEIOU] {vowels++;} 
[a-zA-Z] {consonants++;} 
. ; 
\n {printf("Vowels: %d, Consonants: %d\n", vowels, consonants);} 
%% 

int main() { 
    printf("Enter your string: "); 
    yylex(); 
} 
int yywrap() { 
    return 1; 
}
