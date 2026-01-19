# image histogram
# array of 𝕩 elements with every element being
# "how many elements in the array 𝕨 are of this value"

# treates entire image as one channel
# for multichannel images it will sum histograms of all channels
ImgHist ← {𝕨⊸((+´)∘(⊢ = ⥊∘⊣))¨ ↕𝕩}

# histogram equalization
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

# test data
readimage‿writepng‿freeimageptr ← •Import "../src/images.bqn"

wain‿wain_ptr ← ReadImage "../test_images/jpg/mid.jpg"
wain_mono ← (≍⊏)⌾(⍉⁼)wain # wain but just first channel
FreeImagePtr wain_ptr

uneq‿uneq_ptr ← ReadImage "../test_images/jpg/unequalized.jpg"
uneq_mono ← (≍⊏)⌾(⍉⁼)uneq
FreeImagePtr uneq_ptr

eq‿eq_ptr ← ReadImage "../test_images/jpg/equalized.jpg"
eq_mono ← (≍⊏)⌾(⍉⁼)eq
FreeImagePtr eq_ptr

# test (visualization (create csv to give to mpl)) functions

# get a bunch of columns and a header and put them in a csv
# (only tested with integers)
CsvFile ← {f𝕊h‿d: # file, header, data
     f •file.Lines ⟨h⟩∾(⊣ ∾⟜","⊸∾ ⊢)´¨ •Repr¨¨ <˘ d
}

CsvImageHist ← { of𝕊img: # out file and image
    h ← img ImgHist 256
    of CsvFile "val,count"‿(⍉↕∘≠⊸≍ h)
}

# tests
"wain_mono.csv" CsvImageHist wain_mono
"uneq_mono.csv" CsvImageHist uneq_mono
"eq_mono.csv"   CsvImageHist eq_mono

eqz ← HistEq uneq_mono
"eqz.png" WritePng eqz
"eqz.csv" CsvImageHist eqz

eq_wain ← HistEq wain_mono
"eq_wain.csv" CsvImageHist eq_wain
"eq_wain.png" WritePng eq_wain

