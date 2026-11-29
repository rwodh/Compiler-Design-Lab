#include<stdio.h>  
#include<ctype.h>  
#include<string.h>  
  
int isValid(char *id) {  
    if (!isalpha(id[0]) && id[0] != '_') return 0;  
    for (int i = 1; id[i] != '\0'; i++) {  
        if (!isalnum(id[i]) && id[i] != '_') return 0;  
    }  
    return 1;  
}  
  
void main() {  
    char id[50];  
    printf("Enter identifier: ");  
    scanf("%s", id);  
    if (isValid(id)) {  
        printf("Valid identifier.\n");  
    } else {  
        printf("Invalid identifier.\n");  
    }  
}