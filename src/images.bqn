# header containing main image reading and writing functions
# no processing here

# docs for FFI at
# https://mlochbaum.github.io/BQN/doc/ffi.html
# the following was also used as reference for these
# https://github.com/icendoan/bqn-bindings/blob/main/c.bqn
imread ← "stbi.so" •FFI ⟨"*u8", "stbi_load", "*u8:c8"
	   	 		   		 "&i32", "&i32", "&i32", "i32"⟩
imfree ← "stbi.so" •FFI ⟨"*", "stbi_image_free", "*"⟩

wr_png ← "stbiw.so" •FFI ⟨"i32", "stbi_write_png", "*u8:c8"
	   	 				  "i32", "i32", "i32", "*u8", "i32"⟩
wr_jpg ← "stbiw.so" •FFI ⟨"i32", "stbi_write_jpg", "*u8:c8"
                          "i32", "i32", "i32", "*u8", "i32"⟩

ReadImage ⇐ {
      # remember the null termination
      ptr‿w‿h‿c ← Imread (𝕩∾@)‿⟨0⟩‿⟨0⟩‿⟨0⟩‿0
      w‿h‿c ↩ ⊑¨ w‿h‿c
      arr ← ptr.Read¨ ↕ ×´w‿h‿c
      
      # returns the pointer together with the image so you can
      # free the image after usage
      # (I don't think bqn's gc handles foreign memory)
      (h‿w‿c ⥊ arr)‿ptr
}
# ⊏ arr is gonna be the top row
# ⊏⊏ arr is gonna be the topleft pixel
# ⊏⊏⊏ arr is gonna be the first channel of the topleft pixel

WritePng ⇐ {
         h‿w‿c ← ≢ 𝕩
         Wr_png (𝕨∾@)‿w‿h‿c‿𝕩‿(c×w)
}

WriteJpg ⇐ {
         h‿w‿c ← ≢ 𝕩
         Wr_jpg (𝕨∾@)‿w‿h‿c‿𝕩‿80
}

FreeImagePtr ⇐ {
          Imfree ⟨𝕩⟩
}
