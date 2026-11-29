#include <stdio.h> 
#include <stdlib.h> 
#include <ctype.h>

void main()
{
    FILE *file;
    int ch;
    int charctr = 0;
    file = fopen("test.txt", "r");
    if (file == NULL)
    {
        printf("Error: File does not exist or can not be opened.");
    }
    else
    {
        printf("The content of the file are: ");
        while ((ch = fgetc(file)) != EOF)
        {
            printf("%c", ch);
            if (!isspace(ch))
                charctr++;
        }
        printf("\nThe number of characters in the file are: %d\n\n", charctr);
        fclose(file);
    }
}