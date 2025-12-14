#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <zlib.h>

// Simplified zlib CVE test case
// CVE-2022-37434: Buffer overflow in inflate
int main() {
    unsigned char compressed[100];
    unsigned char decompressed[1000];
    z_stream strm;
    
    // Initialize zlib stream
    strm.zalloc = Z_NULL;
    strm.zfree = Z_NULL;
    strm.opaque = Z_NULL;
    strm.avail_in = 0;
    strm.next_in = Z_NULL;
    
    if (inflateInit(&strm) != Z_OK) {
        return 1;
    }
    
    // Potential buffer overflow if input is malformed
    strm.avail_in = sizeof(compressed);
    strm.next_in = compressed;
    strm.avail_out = sizeof(decompressed);
    strm.next_out = decompressed;
    
    inflate(&strm, Z_NO_FLUSH);
    inflateEnd(&strm);
    
    return 0;
}
