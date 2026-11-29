/*Lex program to count number of words*/
%{ /* Definitions Section*/
#include<stdio.h> 
#include<string.h> 
int i = 0;
%}

%% /* Rules Section*/
([a-zA-Z])+ {i++;}  /* Rule for counting number of words*/
"\n" {printf("Total %d words\n",i);}
%%

int main()
{
printf("Enter your string: ");
yylex(); // The function that starts the analysis
}
int yywrap()
{
return 1;
}