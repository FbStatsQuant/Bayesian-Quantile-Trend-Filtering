# Sol-P1 progress for J5

## Proof plan

Use the same interpolation constant as `supNorm_concentration`. Apply that theorem with
`(σ₀c, L/σ₀, σ₀f̲, σ₀f̄, V̄/σ₀)` and transfer the data hypotheses with `DataHyp.scale`.
Take the inverse image of its good event under division by `σ₀`. Use `pi_scaleData` and the
map formula for a measurable equivalence to transfer the complement bound, since J4 allows an
arbitrary event. Use `posterior_map_inv_smul` for the posterior and the identity
`|θᵢ/σ₀ − θ*ᵢ/σ₀| = |θᵢ − θ*ᵢ|/σ₀` to transfer the strict tail event.

Started on `t3/thm2-solP1-j5` at `cd697ade07b1b36d0bfafda5e9a9e3645a648fb4`.
