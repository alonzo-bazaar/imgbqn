#!/usr/bin/env bqn
images ← •Import "images.bqn"

filepath‿outdir ← •args
# filepath‿outdir ← "png_imgs/Sprite-0001.png"‿"out" # for debug

# read image
img‿ptr ← images.ReadImage filepath

# one thing you could do rather easily
# negate image, and write negated image to file
# (outdir∾"/negated.png") images.WritePng 255-img
# or, to make sure you don't negate the alpha channel (3rd channel)
widht‿height‿n_channels ← ≢ img
non_alpha ← ≠⟜3⊸/↕n_channels
(outdir∾"/negated.png") images.WritePng 255⊸-⌾(non_alpha⊸⊏)⌾(⍉⁼)img
# non_alpha contains all image channels (↕n_channels)
# but explicitly without 3 ≠⟜3⊸/
# now, instead of negating the entire image
# we negate it UNDER "just pick the non alpha channels"
# aka ⌾(non_alpha⊸⊏) (just pick the non alpha)
# ⌾(⍉⁼) (⍉⁼ transposes the image into a channel array
# so ⌾(⍉⁼) does the operation (zero all non alpha) on the image as
# a channel array, then returns the image to its original state)


# another thing we can do is
# isolate all various image channels to their own image
# that is, for each channel, zero out all other channels
# and write resulting image to file


channel_names ← "y"‿"ya"‿"rgb"‿"rgba" ⊑˜ 1-˜n_channels

# {𝕊:
# 	name‿channel ← 𝕩
# 	channels_to_zero ← ≠⟜chanel⊸/↕n_channels
# 	isolated ← 0⚇0⌾(channels_to_zero⊸⊏)⌾(⍉⁼) img
# 	(outdir∾"/just-"∾name∾".png") images.WritePng isolated
# }¨ channel_names⋈¨↕n_channels

# we shall once more need some special alpha handling
# or for rgba images you'd end up with a bunch of transparent pics,
# (we zero'd out the alpha channel)

# so we make sure the alpha channel (3rd channel, when present)
# is never zero'd out, by adding an extra check for "yo this 3?"
# when picking the channels to zero out

{𝕊:
	name‿channel ← 𝕩
	channels_to_zero ← (¬channel‿3⊸(∊˜))⊸/↕n_channels
	isolated ← 0⚇0⌾(channels_to_zero⊸⊏)⌾(⍉⁼) img
	(outdir∾"/just-"∾name∾"-not-transparent.png") images.WritePng isolated
}¨ channel_names⋈¨↕n_channels
