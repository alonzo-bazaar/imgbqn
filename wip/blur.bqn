images ← •Import "images.bqn"
img‿ptr ← images.ReadImage "jpg_imgs/mod.jpg"
tst_img‿tst_ptr ← images.ReadImage "png_imgs/Sprite-0001.png"

≢ tst_img
tst_try ← ⌈⚇0

⊏⊏ 10 {+´⥊⎉3∘(𝕨‿𝕨⊸↕)𝕩} img
⊏⊏  (4‿4⊸↕) img
≢ img
+´⎉1
16÷˜+˝+˝ ⊏⊏ 4‿4↕tst_img
16÷˜ +˝ (∘‿4⊸⥊)⎉3 4‿4↕tst_img
≢  (4‿4⊸↕) img

"blur.png" images.WritePng 

+˝∘+˝ ⊏⊏ (⊢)⎉3 4‿4 ↕ tst_img
"blur.png" images.WritePng {⌈⚇0 16÷˜+˝+˝ ⊏⊏ (⊢)⎉3 4‿4 ↕𝕩} img

⊏⊏ ⌈⚇0 ((÷⟜16)∘+˝∘(+˝))⎉3 4‿4 ↕ tst_img

try ← ((÷⟜16)∘+˝∘(+˝))⎉3 4‿4 ↕ img

⊏⊏ img
⊏⊏ ⌊⚇0 ((÷⟜16)∘+˝∘(+˝))⎉3 4‿4 ↕ img
"blur.png" images.WritePng ⌊⚇0 ((÷⟜16)∘+˝∘(+˝))⎉3 4‿4 ↕ img

(÷⟜9)∘+˝∘(+˝) ⊏⊏ 3‿3 ↕ tst_img

+´+˝ ⊏⊏ 2‿2 ↕ (↕10)×⌜↕10

+´+˝ (↕3)×⌜↕3
{
	
}
