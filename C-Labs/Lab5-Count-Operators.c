#include<stdio.h>  
#include<string.h>  
  
void main() {  
    char str[100], operators[] = "+-*/%=<>!&|";  
    int count = 0;  
    printf("Enter expression: ");  
    fgets(str, sizeof(str), stdin);  
  
    for (int i = 0; str[i] != '\0'; i++) {  
        for (int j = 0; operators[j] != '\0'; j++) {  
            if (str[i] == operators[j]) {  
                printf("Operator: %c\n", str[i]);  
                count++;  
            }  
        }  
    }  
    printf("Total operators: %d\n", count);  
}