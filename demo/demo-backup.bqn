#!/usr/bin/env bqn
images ← •Import "images.bqn"

filepath‿outdir ← •args
img‿ptr ← images.ReadImage filepath

widht‿height‿n_channels ← ≢ img

non_alpha ← ≠⟜3⊸/↕n_channels

(outdir∾"/negated.png") images.WritePng 255⊸-⌾(non_alpha⊸⊏)⌾(⍉⁼)img

channel_names ← "y"‿"ya"‿"rgb"‿"rgba" ⊑˜ 1-˜n_channels

{𝕊:
	name‿channel ← 𝕩
	channels_to_zero ← (¬channel‿3⊸(∊˜))⊸/↕n_channels
	isolated ← 0⚇0⌾(channels_to_zero⊸⊏)⌾(⍉⁼) img
	(outdir∾"/just-"∾name∾"-not-transparent.png") images.WritePng isolated
}¨ channel_names⋈¨↕n_channels
