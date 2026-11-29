#include<stdio.h>  
#include<string.h>  
  
void main() {  
    char line[100];  
    printf("Enter a line: ");  
    fgets(line, sizeof(line), stdin);  
  
    if (strncmp(line, "//", 2) == 0 || strncmp(line, "/*", 2) == 0) {  
        printf("It is a comment.\n");  
    } else {  
        printf("It is not a comment.\n");  
    }  
}