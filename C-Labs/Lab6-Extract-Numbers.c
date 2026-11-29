#include<stdio.h>  
#include<ctype.h>  
  
void main() {  
    char str[100];  
    printf("Enter string: ");  
    fgets(str, sizeof(str), stdin);  
  
    printf("Collected numbers: ");  
    for (int i = 0; str[i] != '\0'; i++) {  
        if (isdigit(str[i])) {  
            printf("%c", str[i]);  
        }  
    }  
    printf("\n");  
}