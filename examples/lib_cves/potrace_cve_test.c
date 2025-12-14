#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// Simplified potrace test case
// Potrace buffer handling test
int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s <input_file>\n", argv[0]);
        return 1;
    }
    
    FILE *f = fopen(argv[1], "rb");
    if (!f) {
        printf("Failed to open file\n");
        return 1;
    }
    
    // Read file (potential buffer issues)
    char buffer[1024];
    size_t read = fread(buffer, 1, sizeof(buffer), f);
    
    // Process buffer (potential OOB if read > sizeof(buffer))
    for (size_t i = 0; i < read && i < sizeof(buffer); i++) {
        buffer[i] = buffer[i] ^ 0xFF;
    }
    
    fclose(f);
    return 0;
}
