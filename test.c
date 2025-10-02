// C code used to test the strlen2 function

#include <stdio.h>
#include "strlen2.h"

int main() {
    char testString[] = "Hello, world!";
    int len = strlen2(testString);
    printf("The string '%s' has length %d\n", &testString, len);
    return 0;
}