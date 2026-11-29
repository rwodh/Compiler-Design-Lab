/* Lex program to count and remove comments from C program */
%{
#include<stdio.h>
int comment_count = 0;
FILE *output;
%}

%%
"//".*                  { comment_count++; }                  /* single line comment */
"/*"([^*]|\*+[^*/])*\*+"/" { comment_count++; }              /* multi line comment */
.                       { fprintf(output, "%s", yytext); }    /* copy everything else */
\n                      { fprintf(output, "\n"); }
%%

int main() {
    output = fopen("clean_program.c", "w");   /* output file name */
    yyin = fopen("input.c", "r");             /* input C program */
    if (!yyin) {
        printf("Error: input.c not found!\n");
        return 1;
    }
    yylex();
    fclose(output);
    printf("Total comment lines removed: %d\n", comment_count);
    printf("Clean program saved as: clean_program.c\n");
    return 0;
}

int yywrap() {
    return 1;
}