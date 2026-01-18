images ← •Import "images.bqn"

0 ≢ img‿ptr ← images.ReadImage "./jpg_imgs/mod.jpg"
0 ≢ tst_img‿tst_ptr ← images.ReadImage "./png_imgs/Sprite-0001.png"

ZeroBut ← {(𝕨⊑𝕩)⌾(𝕨⊸⊑) (0↑˜≠𝕩)}

# slow as fuck
1 (0⊸{w‿h‿c ← ≢ 𝕩 ⋄ 𝕨⊸ZeroBut ⎉1 𝕩})•_timed img

1 (0⊸{w‿h‿c ← ≢ 𝕩 ⋄  ⎉1 𝕩})•_timed img

{[0⊏𝕩, 0 , 0]}⚇1 img

1↑0 {w‿h‿c ← ≢ 𝕩 ⋄ (1⌾(𝕨⊸⊑)(c↑0))⎉1 𝕩} img
1↓0 {w‿h‿c ← ≢ 𝕩 ⋄ (1⌾(𝕨⊸⊑) (c↑0))⎉1 𝕩} img

"idfk.png" images.WritePng (3 ↑ ≍ 0 ⊏ ⍉⁼img)

≢ tst_img
≢ ⍉⁼tst_img

0⊏

"idfk.png" images.WritePng

 1‿2‿3‿4

1 0⊸{(-⟜1)∘≠⊸⊑ ⍉255⚇0⌾(¯1⊸↑)4↑ ≍ 𝕨⊏⍉⁼𝕩}•_timed img
0 {(-⟜1)∘≠⊸⊑ ⍉255⚇0⌾(¯1⊸↑)4↑ ≍ 𝕨⊏⍉⁼𝕩} img

(-⟜1)∘≠⊸⊑ ⍉

# ⍉⁼ my beloved

# separate image channels
# r‿g‿b‿a ← ⍉⁼ image
# extract channel from image
# channel ⊏ ⍉⁼img
# fix image channel to some value
# value⚇0⌾(channel⊸⊏)⌾(⍉⁼)image
# set image channel to some array 
# array⌾(channel⊸⊏)⌾(⍉⁼)image
# assemble channels into image (⍉ r‿g‿b‿a)

0{w‿h‿c ← ≢ 𝕩 ⋄ 255⚇0⌾(¯1⊸↑)c↑ ≍ 𝕨⊏⍉⁼𝕩}tst_img

tst_img

0⊏ 4↑ ≍ 0⊏⍉⁼tst_img
1⊏ 4↑ ≍ 0⊏⍉⁼tst_img
2⊏ 4↑ ≍ 0⊏⍉⁼tst_img
3⊏ 4↑ ≍ 0⊏⍉⁼tst_img

0 ⊏ ⍉⁼tst_img
1 ⊏ ⍉⁼tst_img
2 ⊏ ⍉⁼tst_img
3 ⊏ ⍉⁼tst_img

