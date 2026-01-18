#include<stdio.h>

#define STB_IMAGE_IMPLEMENTATION
#include "../stb/stb_image.h"

int main() {
	int width, height, nchans;
	unsigned char* data;
	const char* filename = "files/file.png";
	if(stbi_info(filename, &width, &height, &nchans)) {
		data = stbi_load(filename, &width, &height, &nchans, 0);
		puts("file caricato con successo");
		printf("widht %d : height %d : nchans %d\n",
				width, height, nchans);

        int limit = width*height*nchans;
        for(int i = 0; i<limit; ++i) {
            printf("%d, ", (int)data[i]);
        }
        puts("");
	}
	else {
		puts("ma vaffanculo");
        return 1;
	}

	// deallocating things once the program is about to die is for losers
	return 0;
}
