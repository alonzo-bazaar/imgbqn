#!/usr/bin/env bqn
images ← •Import "images.bqn"

SplitFirst ← (⊐(↑⋈+⟜1⊸↓)⊣)
SplitLast ← ((⌽⊸⊐)(-⟜1⊸↑⋈↓)⊣)

img‿ptr ← images.ReadImage "files/Sprite-0001.png"

# write r, g, and  b channels separately to three files
("out"∾"/just-r.png") images.WritePng ({[0⊏𝕩,0,0]}⎉1 img)
("out"∾"/just-g.png") images.WritePng ({[0,1⊏𝕩,0]}⎉1 img)
("out"∾"/just-b.png") images.WritePng ({[0,0,2⊏𝕩]}⎉1 img)

images.FreeImagePtr ptr
