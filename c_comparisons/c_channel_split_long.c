#include<stdio.h>
#include<time.h>
#include<string.h>

#define STB_IMAGE_IMPLEMENTATION
#include "../stb/stb_image.h"

// https://stackoverflow.com/questions/361363/how-to-measure-time-in-milliseconds-using-ansi-c/36095407#36095407
static long get_nanos(void) {
    struct timespec ts;
    timespec_get(&ts, TIME_UTC);
    return (long)ts.tv_sec * 1000000000L + ts.tv_nsec;
}

void write_channel(long* const restrict buf,
                   const long* const restrict data, const int channel,
                   const int width, const int height, const int nchans) {
    const int size = width*height*nchans;
    for(int i = channel; i<size; i+=nchans) {
        buf[i] = data[i];
    }
}

int main(int argc, char** argv) {
    if(argc != 2) {
        puts("nope");
        exit(1);
    }
    
    const char* filename = argv[1];
    
    int width, height, nchans;
    unsigned char* data;

    if(stbi_info(filename, &width, &height, &nchans)) {
        data = stbi_load(filename, &width, &height, &nchans, 0);
    }
    else {
        puts("ma vaffanculo");
        return 1;
    }
    long nanos = get_nanos() - nanos;
    printf("took %f seconds to read file\n", nanos/1000000000.0f);

    // voglio vedere se spostare long in giro è più lungo di spostare char in giro
    const int size = width*height*nchans;
    long* copy = (long*) malloc(size*sizeof(long));
    for(int i = 0; i<size; ++i) {
	copy[i] = (long)data[i];
    }
    stbi_image_free(data);

    nanos = get_nanos();
        long* buf = (long*) malloc(size*sizeof(long));
        memset(buf, 0, size*sizeof(long));
        write_channel(buf, copy, 0, width, height, nchans);
    nanos = get_nanos() - nanos;
    printf("took %f seconds write red channel to buffer (malloc and memset)\n", nanos/1000000000.0f);

    nanos = get_nanos();
        memset(buf, 0, size);
        write_channel(buf, copy, 1, width, height, nchans);
    nanos = get_nanos() - nanos;
    printf("took %f seconds write green channel to buffer (just memeset here)\n", nanos/1000000000.0f);

    memset(buf, 0, size);
    nanos = get_nanos();
        write_channel(buf, copy, 2, width, height, nchans);
    nanos = get_nanos() - nanos;
    printf("took %f seconds write blue channel to buffer (neither malloc nor memset here)\n", nanos/1000000000.0f);

    free(buf);
    return 0;
}
