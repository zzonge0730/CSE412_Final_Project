#include <stdio.h>
#include <stdlib.h>
#include <png.h>

// Simplified libpng CVE test case
// CVE-2022-42800: Integer overflow in png_image_free
int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s <png_file>\n", argv[0]);
        return 1;
    }
    
    png_image image;
    memset(&image, 0, sizeof(image));
    image.version = PNG_IMAGE_VERSION;
    
    if (png_image_begin_read_from_file(&image, argv[1])) {
        image.format = PNG_FORMAT_RGBA;
        png_bytep buffer = (png_bytep)malloc(PNG_IMAGE_SIZE(image));
        
        if (buffer) {
            // Potential integer overflow in size calculation
            png_image_finish_read(&image, NULL, buffer, 0, NULL);
            free(buffer);
        }
        
        png_image_free(&image);
    }
    
    return 0;
}
