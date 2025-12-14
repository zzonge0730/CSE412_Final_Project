#include <stdio.h>
#include <stdlib.h>

// CVE-like: Use-after-free vulnerability
void vulnerable_function() {
    int *ptr = (int*)malloc(sizeof(int));
    *ptr = 42;
    free(ptr);
    // Dangerous: using freed memory
    printf("Value: %d\n", *ptr);  // Use-after-free
}

int main() {
    vulnerable_function();
    return 0;
}
