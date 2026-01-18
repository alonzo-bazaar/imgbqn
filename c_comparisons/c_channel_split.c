#include<stdio.h>
#include<time.h>
#include<string.h>

#define STB_IMAGE_IMPLEMENTATION
#include "../stb/stb_image.h"
#define STB_IMAGE_WRITE_IMPLEMENTATION
#include "../stb/stb_image_write.h"

// https://stackoverflow.com/questions/361363/how-to-measure-time-in-milliseconds-using-ansi-c/36095407#36095407
static long get_nanos(void) {
    struct timespec ts;
    timespec_get(&ts, TIME_UTC);
    return (long)ts.tv_sec * 1000000000L + ts.tv_nsec;
}

void write_channel(unsigned char* const restrict buf,
				   const unsigned char* const restrict data, const int channel,
				   const int width, const int height, const int nchans) {
	const int size = width*height*nchans;
	for(int i = channel; i<size; i+=nchans) {
		buf[i] = data[i];
	}
}

int write_image(unsigned char* const restrict filename,
				 const unsigned char* const restrict data,
				 const int width, const int height, const int nchans) {
	return stbi_write_png(filename, width, height, nchans, data, width*nchans);
}

int main(int argc, char** argv) {
    if(argc != 3) {
    	puts("nope");
    	exit(1);
    }
    
    const char* filename = argv[1];
    
    int len = strlen(argv[2]);
    char* outdir = (char*)malloc(len + 11);
    strcpy(outdir, argv[2]);
    
    int width, height, nchans;
    unsigned char* data;

    long nanos = get_nanos();
	if(stbi_info(filename, &width, &height, &nchans)) {
		data = stbi_load(filename, &width, &height, &nchans, 0);
	}
	else {
		puts("ma vaffanculo");
        return 1;
	}
    nanos -= get_nanos();
    printf("took %f seconds to read file\n", nanos/1000000000.0f);

    const int size = width*height*nchans;

    outdir[len] = 0;
    outdir = strcat(outdir, "just_r.png");
    nanos = get_nanos();
            unsigned char* buf = (unsigned char*) malloc(width*height*nchans*sizeof(unsigned char));
	    memset(buf, 0, size);
	    write_channel(buf, data, 0, width, height, nchans);
    nanos -= get_nanos();
    printf("took %f seconds write red channel to buffer (malloc and memset)\n", nanos/1000000000.0f);

    nanos = get_nanos();
	    write_image(outdir, buf, width, height, nchans);
    nanos -= get_nanos();
    printf("took %f seconds write red channel to file\n", nanos/1000000000.0f);

    outdir[len] = 0;
    outdir = strcat(outdir, "just_g.png");
    nanos = get_nanos();
	    memset(buf, 0, size);
	    write_channel(buf, data, 1, width, height, nchans);
    nanos -= get_nanos();
    printf("took %f seconds write green channel to buffer (just memeset here)\n", nanos/1000000000.0f);

    nanos=get_nanos();
	    write_image(outdir, buf, width, height, nchans);
    nanos -= get_nanos();
    printf("took %f seconds write green channel to file\n", nanos/1000000000.0f);

    outdir[len] = 0;
    outdir = strcat(outdir, "just_b.png");
    memset(buf, 0, size);
    nanos = get_nanos();
	    write_channel(buf, data, 2, width, height, nchans);
    nanos -= get_nanos();
    printf("took %f seconds write blue channel to buffer (neither malloc nor memset here)\n", nanos/1000000000.0f);

    nanos = get_nanos();
	    write_image(outdir, buf, width, height, nchans);
    nanos -= get_nanos();
    printf("took %f seconds write blue channel to file\n", nanos/1000000000.0f);

    stbi_image_free(data);
    free(buf);
    free(outdir);
    return 0;
}
