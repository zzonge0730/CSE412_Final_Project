#include <stdio.h>

// CVE-like: Out-of-bounds array access
void vulnerable_function() {
    int arr[5] = {1, 2, 3, 4, 5};
    // Dangerous: accessing beyond array bounds
    for (int i = 0; i <= 10; i++) {  // Should be i < 5
        printf("arr[%d] = %d\n", i, arr[i]);  // OOB access
    }
}

int main() {
    vulnerable_function();
    return 0;
}
