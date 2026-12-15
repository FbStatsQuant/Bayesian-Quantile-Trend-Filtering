# Run from the repository root. This short chain is a graphical demonstration.
# Stage only the native dependencies used by e30_setup, outside the checkout.
source("engineering/E30_Joint/sampler/Joint_Sampler_Floored.R")

fit_fan <- function() {
  stage <- file.path(tempdir(), "fan")
  kernels <- list(
    individual = c("engineering/E_T21_Harness/sampler/Individual_Sampler_PMALA_Augmented_h.R",
                   "engineering/E21_Hier_Lambda/sampler/prox_admm_metric.cpp"),
    joint = c("method/joint/prox_box_metric.cpp", "engineering/E30_Joint/sampler/prox_box_sqrt.cpp")
  )
  for (name in names(kernels)) {
    dest <- file.path(stage, "method", name)
    dir.create(dest, recursive = TRUE)
    stopifnot(all(file.copy(kernels[[name]], dest)))
  }
  e30_setup(stage)
  set.seed(31415)
  n <- 400L
  x <- seq(0, 1, length.out = n)
  bump <- function(center, width) exp(-0.5 * ((x - center) / width)^2)
  signal <- 0.9 * sin(4 * pi * x - 0.8) + 2.85 * bump(0.415, 0.045) -
    0.95 * bump(0.71, 0.045) + 1.45 * pmax(0, (x - 0.84) / 0.16)
  spread <- 0.24 + 0.52 * bump(0.20, 0.059) + 0.67 * bump(0.55, 0.075) +
    0.48 * bump(0.91, 0.065)
  z <- rnorm(n)
  y <- signal + spread * (z + 0.34 * abs(z) * sin(5 * pi * x))
  levels <- c(.05, .10, .20, .35, .50, .65, .80, .90, .95)
  set.seed(27182)
  fit <- gibbs_joint_floored(
    y, levels, order = 2L, a0 = 1, b0 = 1, hyper = "p2", floor_kappa = 1e-3,
    lambda_init = 1.01 * 1e-3 * n^2.5, gibbs_iter = 3200L, gibbs_burn = 1200L,
    warm = 200L, verbose = TRUE
  )
  theta <- fit$theta
  stopifnot(all(dim(theta) == c(2000L, n, length(levels))), all(is.finite(theta)))
  for (j in 2:length(levels)) stopifnot(all(theta[,,j] >= theta[,,j-1L]))
  q <- apply(theta, c(2, 3), mean)
  colnames(q) <- sprintf("q%02d", as.integer(round(levels * 100)))
  data.frame(index = seq_len(n), y, q)
}
out <- commandArgs(trailingOnly = TRUE)
if (length(out) > 1) stop("Expected at most one output filename.")
write.csv(fit_fan(), if (length(out)) out else "examples/gallery/fan.csv", row.names = FALSE)
