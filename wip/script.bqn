#!/usr/bin/env bqn
images ← •Import "images.bqn"

filepath‿outdir ← •args

SplitFirst ← (⊐(↑⋈+⟜1⊸↓)⊣)
SplitLast ← ((⌽⊸⊐)(-⟜1⊸↑⋈↓)⊣)

filedir‿filename ← filepath SplitLast '/'
filefile‿fileext ← filename SplitLast '.'

# fileext is either png, jpeg, jpg... if '.' ∊ filepath
# ⟨⟩ otherwise
# filefile is the file name without the dot or extension

# img‿ptr ← images.ReadImage filepath
img‿ptr ← images.ReadImage ⊑•args

# write r, g, and  b channels separately to three files
(outdir∾"/just-r.png") images.WritePng ({[0⊏𝕩,0,0]}⎉1 img)
(outdir∾"/just-g.png") images.WritePng ({[0,1⊏𝕩,0]}⎉1 img)
(outdir∾"/just-b.png") images.WritePng ({[0,0,2⊏𝕩]}⎉1 img)

images.FreeImagePtr ptr
