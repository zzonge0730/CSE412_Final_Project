#include <stdio.h>
#include <stdlib.h>
#include <tiffio.h>

// Simplified libtiff CVE test case
// CVE-2022-34526: Out-of-bounds read in TIFFReadRGBAImage
int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s <tiff_file>\n", argv[0]);
        return 1;
    }
    
    TIFF *tif = TIFFOpen(argv[1], "r");
    if (!tif) {
        printf("Failed to open TIFF file\n");
        return 1;
    }
    
    uint32 width, height;
    TIFFGetField(tif, TIFFTAG_IMAGEWIDTH, &width);
    TIFFGetField(tif, TIFFTAG_IMAGELENGTH, &height);
    
    uint32 *raster = (uint32*)_TIFFmalloc(width * height * sizeof(uint32));
    if (raster) {
        // Potential OOB if width/height are corrupted
        TIFFReadRGBAImage(tif, width, height, raster, 0);
        _TIFFfree(raster);
    }
    
    TIFFClose(tif);
    return 0;
}
