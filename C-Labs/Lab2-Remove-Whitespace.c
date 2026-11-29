#include<stdio.h>  
#include<stdlib.h>  
#include<ctype.h>  
  
void main() {  
    FILE *file;  
    int ch;  
    file = fopen("test.txt", "r");  
  
    if (file == NULL) {  
        printf("Error: File does not exist or can not be opened.");  
    } else {  
        printf("\nThe content without whitespace: ");  
        while ((ch = fgetc(file)) != EOF) {  
            if (!isspace(ch)) {  
                printf("%c", ch);  
            }  
        }  
        printf("\n");  
        fclose(file);  
    }  
}