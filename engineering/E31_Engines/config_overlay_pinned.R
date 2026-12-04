# Overlay: run the pinned (authors' dense) Onizuka sampler instead of the banded one. Equivalent to setting cfg$onizuka_impl = "pinned".
# NOTE: the pinned HS draw is not exact at HS conditioning (VALIDATION_BASIS.md); the pinned time limits at n = 1000 and 2000 are much longer.
cfg$onizuka_impl <- "pinned"
cfg$onizuka$aux_shape <- 0.5
