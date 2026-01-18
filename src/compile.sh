#!/usr/bin/env bash

# script to compile stb so we can use it from bqn

# download stb if not found
if [[ ! -d 'stb' ]] ; then
	echo "stb not found: cloning it"
	git clone --depth 1 'https://github.com/nothings/stb'
fi

# compile stb
echo "compiling stb_image"
# idk what fPIC is for the compiler just told me to use it
cc -fPIC -lm -shared -O2 -x c\
   -o stbi.so\
   -DSTB_IMAGE_IMPLEMENTATION\
   stb/stb_image.h

echo "compiling stb_image_write"
cc -fPIC -lm -shared -O2 -x c\
   -DSTB_IMAGE_WRITE_IMPLEMENTATION\
   -o stbiw.so\
   stb/stb_image_write.h
