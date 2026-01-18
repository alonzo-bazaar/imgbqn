images ← •Import "images.bqn"

big_img‿big_ptr ← images.ReadImage "../jpg_imgs/big.jpg"
img‿ptr ← images.ReadImage "../jpg_imgs/mod.jpg"
tst_img‿tst_ptr ← images.ReadImage "../png_imgs/Sprite-0001.png"

BoxBlur ← {
	 im_width‿im_height‿im_chans ← ≢ 𝕩
	 win_length ← ×´𝕨

	 ⌊ ÷⟜win_length (+˝∘(∘‿im_chans⊸⥊))⎉¯2 𝕨 ↕ 𝕩
}

# shall fft later
StencilIsh ← {
	 im_width‿im_height‿im_chans ← ≢ 𝕩
	 win_length ← ≠⥊𝕨

	 ⌊ ÷⟜win_length (+˝∘(∘‿im_chans⊸⥊)∘(𝕨⊸×))⎉¯2 (≢𝕨) ↕ 𝕩
}

# the ≢ at the  beginning of every line is for
# running this shit in a repl without having the entire (rather big)
# image array being dumped into the stdout 
# as that seems to really fuck the comint buffer up

vertest	←	128 + ([1,0,-1]˘↕3) StencilIsh tst_img
vertical	←	128 + ([1,0,-1]˘↕3) StencilIsh img
hortest	←	128 + (⍉[1,0,-1]˘↕3) StencilIsh tst_img
horizontal ←	128 + (⍉[1,0,-1]˘↕3) StencilIsh img

bigvert ←	128 + ([1,0,-1]˘↕3) StencilIsh big_img
bighori ←	128 + (⍉[1,0,-1]˘↕3) StencilIsh big_img

moreblurred ← 10‿10 BoxBlur img
lessblurred ← 4‿4 BoxBlur img

"moreblurred.png" images.WritePng moreblurred
"lessblurred.png" images.WritePng lessblurred

"vertical.png" images.WritePng vertical
"vertest.png" images.WritePng vertest

"horizontal.png" images.WritePng horizontal
"hortest.png" images.WritePng hortest
 
