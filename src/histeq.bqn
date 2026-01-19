# functions for histogram normalization

# Image Histogram
# array of 𝕩 elements with every element being
# "how many elements in the array 𝕨 are of this value"

# treates entire image as one channel
# for multichannel images it will sum histograms of all channels
ImgHist ← {𝕨⊸((+´)∘(⊢ = ⥊∘⊣))¨ ↕𝕩}

# Histogram Equalization
# treats entire image as one channel
# to equalize each channel separately do HistEq˘⌾(⍉⁼)<image>

# for the theory see
# https://en.wikipedia.org/wiki/Histogram_equalization
# implementation based on article from this fine fellow
# https://polaris000.medium.com/histogram-equalization-c67bfa9e2a3b
HistEq ← { 𝕊img:
    hist ← img ImgHist 256
    hist_cdf ← +` hist
    ⌊ 0.5+{(255× 𝕩⊏hist_cdf) ÷ ≠𝕩}⌾⥊ img
}
