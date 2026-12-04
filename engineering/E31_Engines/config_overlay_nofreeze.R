# Overlay for pilots run before the data freeze exists (or outside the run folder that holds data_freeze/): regenerate the data only,
# as before HQ O17. Not allowed in production (validate_config(production = TRUE) refuses it). Use with E31_CFG_OVERLAY=<path>.
cfg$data_freeze <- "off"
