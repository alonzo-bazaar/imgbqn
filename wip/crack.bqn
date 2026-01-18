images ← •Import "images.bqn"

0≢img‿ptr ← images.ReadImage "jpg_imgs/mod.jpg"
0≢smol‿sptr ← images.ReadImage "png_imgs/Sprite-0001.png"
# ≡ img (1)
# ≡ smol (1)
# ≡ 4‿4↕smol (1)
# todo tensore

# (⊏⊏⊏ ⊣⎉3 4‿4↕smol) ≡ ⊏ 4‿4↑ smol # (1) (primi 4 pixel)
# (⊏⊏ ⊣⎉3 4‿4↕smol) ≡ 4‿4↑ smol # (1) (primi 4×x pixel)

⌈16÷˜+˝16‿∘⥊4‿4↑ smol # average dei primi 4x4 pixel
blur4 ← {⌈16÷˜+˝16‿∘⥊𝕩}⎉3 4‿4↕ smol # box blur raggio 4 pixel

⌈∘(÷⟜16)∘(+˝∘(16‿∘⊸⥊∘(4‿4⊸↑))) smol # average dei primi 4x4 pixel

# qualche idea del cazzo
4‿4 {⌈(÷⟜(×´𝕨))+˝(×´𝕨)‿∘⥊𝕨↑𝕩} smol # average dei primi nxm pixel
"tallblur.png" images.WritePng 16‿1 {𝕨{⌈(÷⟜(×´𝕨))+˝(×´𝕨)‿∘⥊𝕩}⎉3 𝕨↕𝕩} img
"longblur.png" images.WritePng 1‿16 {𝕨{⌈(÷⟜(×´𝕨))+˝(×´𝕨)‿∘⥊𝕩}⎉3 𝕨↕𝕩} img

# potrebbe essere un'idea migliore implementare tallblur/longblur con nudge

"tillblur.png" images.WritePng ⌈ (+´ ⟨img, »img, »»img, »»»img, »»»»img, »»»»»img⟩ ÷ 6)
"lingblur.png" images.WritePng ⌈ (+´ ⟨img, »˘img, »»˘img, »»»˘img, »»»»˘img, »»»»»˘img⟩ ÷ 6)

⟨smol, »smol, »»smol, »»»smol, »»»»smol, »»»»»smol⟩

10↑0
↕10

((↕10)↑¨0) »¨ smol

⟨
(0↑0) » ↕6
(1↑0) » ↕6
(2↑0) » ↕6
⟩

((↑⟜0)⊸»⟜(↕8))¨ ↕6 # ↕8 shiftato in 6 modi diversi

(»⍟)⟜1 smol

((↕3)↑¨0)⊸» ↕3

Shisu ← {2÷˜𝕩+»⍟𝕨𝕩} # shift sum

# write em out
"blout/shiblur.png" images.WritePng  ⌈ 16 Shisu 8 Shisu 4 Shisu 2 Shisu 1 Shisu img
"blout/tilblur.png" images.WritePng  ⌈16{𝕨÷˜+´»⍟(↕𝕨)𝕩}img # tall asf boi
"blout/lingblur.png" images.WritePng ⌈16{𝕨÷˜+´»˘⍟(↕𝕨)𝕩}img # long asf boi
"blout/blir.png" images.WritePng     ⌈16{𝕨÷˜+´»⍟(↕𝕨)𝕩}16{𝕨÷˜+´»˘⍟(↕𝕨)𝕩}img
# not bad, not bad at all

# these ones are slow as fuck
"blout/tallblur.png" images.WritePng 16‿1 {𝕨{⌈(÷⟜(×´𝕨))+˝(×´𝕨)‿∘⥊𝕩}⎉3 𝕨↕𝕩} img
"blout/longblur.png" images.WritePng 1‿16 {𝕨{⌈(÷⟜(×´𝕨))+˝(×´𝕨)‿∘⥊𝕩}⎉3 𝕨↕𝕩} img
"blout/blur.png" images.WritePng 16‿16 {𝕨{⌈(÷⟜(×´𝕨))+˝(×´𝕨)‿∘⥊𝕩}⎉3 𝕨↕𝕩} img

Shisu ← {2÷˜𝕩+»⍟𝕨𝕩} # shift sum

5 ((0⊸»)⍟⊣⊣⊢) ↕5‿5
2 ({»𝕩}⍟⊣⊣⊢) ↕5‿5
1 (»⍟⊣⊢⊢) ↕10
 (»⍟⊣⊣⊢) ↕10

≢ ⌈16 Shisu 8 Shisu 4 Shisu 2 Shisu 1 Shisu img
≢ ⌈16{𝕨÷˜+´»⍟(↕𝕨)𝕩}img
≢ ⌈16{𝕨÷˜+´»⍟(↕𝕨)𝕩}img # tall asf boi
≢ ⌈16{𝕨÷˜+´»˘⍟(↕𝕨)𝕩}img # long asf boi
≢ ⌈16{𝕨÷˜+´»⍟(↕𝕨)𝕩}16{𝕨÷˜+´»˘⍟(↕𝕨)𝕩}img
