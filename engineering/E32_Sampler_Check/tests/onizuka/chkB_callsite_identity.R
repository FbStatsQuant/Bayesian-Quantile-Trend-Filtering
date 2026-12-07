# E32 reviewer check B (read-only on the repo): call-site identity of the banded samplers.
# Reference = the PINNED text with only its theta lines replaced IN MEMORY by a dense Cholesky draw that maps the same n normals the same
# way (theta = Q^-1 B + sigma R^-1 z, R = chol(Q) upper = L'). Same seed => the banded chain must reproduce the reference sweep by sweep
# to roundoff, for as long as roundoff has not flipped a rejection step. GIGrvg / MCMCpack are not installed on the PC: both arms use the
# SAME stand-in draws (rinvgamma = MCMCpack's definition 1/rgamma(shape, rate); rgig = exact GIG draws: lambda 1/2 by the inverse-Gaussian
# reciprocal, large lambda by rejection from a gamma). The identity tests the code paths, not the stand-ins.
# Usage: Rscript --vanilla chkB_callsite_identity.R REPO
args <- commandArgs(trailingOnly = TRUE); repo <- normalizePath(args[1], mustWork = TRUE)
banded_file <- file.path(repo, "engineering", "E31_Engines", "BQTF-function_banded.R")
pinned_file <- file.path(repo, "experiments", "extreme_quantiles", "packages", "Extreme_Onizuka", "source", "BQTF-function.R")
rgig_stub <- function(n = 1, lambda, chi, psi) {
  stopifnot(n == 1, lambda > 0, psi > 0, chi >= 0)
  if (lambda == 0.5 && chi > 0) {              # 1/X ~ inverse Gaussian(mean sqrt(psi/chi), shape psi)
    mu <- sqrt(psi / chi); t <- mu * rnorm(1)^2 / (2 * psi); x <- mu / (1 + t + sqrt(t * (2 + t)))
    ig <- if (runif(1) <= mu / (mu + x)) x else mu^2 / x
    return(1 / ig)
  }
  return(rgamma(1, lambda, rate = psi / 2))   # stand-in for the single large-lambda draw (Laplace gamma): chi ignored, same in both arms

}
mk_env <- function() {
  env <- new.env(parent = globalenv())
  env$library <- function(package, ...) { pkg <- as.character(substitute(package))
    if (!requireNamespace(pkg, quietly = TRUE)) return(invisible(NULL)); suppressPackageStartupMessages(base::library(pkg, character.only = TRUE)) }
  env$rgig <- rgig_stub
  env$rinvgamma <- function(n, shape, scale = 1) 1 / rgamma(n = n, shape = shape, rate = scale)
  env
}
# reference: pinned text, theta lines -> dense Cholesky, return also sigma^2
pl <- readLines(pinned_file, warn = FALSE)
stopifnot(trimws(pl[106]) == "A <- solve(TD%*%diag(1/(ww*tau2vec))%*%D + diag(cc) )", trimws(pl[107]) == "A <- (t(A) + A)/2",
          trimws(pl[109]) == "th <- mvrnorm(1, A%*%B, sig2*A)", trimws(pl[248]) == "A <- solve(TD%*%diag(1/(ww))%*%D + diag(cc) )",
          trimws(pl[249]) == "A <- (t(A) + A)/2", trimws(pl[251]) == "th <- mvrnorm(1, A%*%B, sig2*A)",
          trimws(pl[155]) == "return(th.pos)", trimws(pl[291]) == "return(th.pos)")
pl[106] <- "Rc <- chol(TD%*%diag(1/(ww*tau2vec))%*%D + diag(cc))"; pl[248] <- "Rc <- chol(TD%*%diag(1/(ww))%*%D + diag(cc))"
pl[c(107, 249)] <- ""
pl[c(109, 251)] <- "th <- as.vector(backsolve(Rc, forwardsolve(t(Rc), B)) + sqrt(sig2)*backsolve(Rc, rnorm(n)))"
pl[c(155, 291)] <- "return(structure(th.pos, sigma2 = sig.pos))"
P <- mk_env(); eval(parse(text = pl), envir = P)
bl <- readLines(banded_file, warn = FALSE)
load_banded <- function(edit = NULL) { l <- bl
  if (!is.null(edit)) { hit <- grep(edit[1], l, fixed = TRUE); stopifnot(length(hit) >= 1L); l[hit] <- sub(edit[1], edit[2], l[hit], fixed = TRUE) }
  e <- mk_env(); eval(parse(text = l), envir = e); e }
Bn <- load_banded()
stopifnot(identical(unname(tools::md5sum(banded_file)), unname(tools::md5sum(banded_file))))
sim <- function(n, base, tau, seed) { set.seed(seed); u <- seq_len(n) / n
  f <- if (base == "VS") 2 + sin(4 * u - 2) + 2 * exp(-30 * (4 * u - 2)^2) else sin(2 * pi * u); f + rnorm(n, 0, (1 + u^2) / 4) }
cmp <- function(env_b, prior, n, base, tau, mc, seed = 7L) {
  y <- sim(n, base, tau, 1L); fn <- c(hs = "BQTF.MCMC.HS.multi", lap = "BQTF.MCMC.Lap.multi")[[prior]]
  set.seed(seed); r <- P[[fn]](X = seq_len(n), Y = y, TForder = 2, pp = tau, mc = mc, sparse = FALSE, sig.init = c(1, 1))
  set.seed(seed); b <- tryCatch(env_b[[paste0(fn, ".banded")]](X = seq_len(n), Y = y, TForder = 2, pp = tau, mc = mc, sparse = FALSE, sig.init = c(1, 1),
                        aux_shape = 0.5, draw = "chol", extras = TRUE), error = function(e) conditionMessage(e))
  if (is.character(b)) return(list(err = b))
  dth <- vapply(seq_len(mc), function(k) max(abs(b$theta[k, ] - r[k, ])) / max(abs(r[k, ])), 1)
  dsg <- abs(b$sigma2 - attr(r, "sigma2")) / attr(r, "sigma2")
  d <- pmax(dth, dsg); first <- which(d > 1e-6)[1]
  list(d = d, first = first, b = b, n_sweeps_equal = if (is.na(first)) mc else first - 1L)
}
cat("=== correct code: banded vs pinned-text-with-dense-Cholesky, same seed ===\n")
for (cf in list(list(n = 60L, base = "VS", tau = 0.3), list(n = 120L, base = "S", tau = 0.9)))
  for (prior in c("hs", "lap")) {
    o <- cmp(Bn, prior, cf$n, cf$base, cf$tau, mc = 150L)
    q <- o$n_sweeps_equal
    cat(sprintf("%-3s n=%3d %-2s tau=%.2f: sweeps identical to 1e-6 (theta and sigma2): %d of 150; max rel diff over sweeps 1..%d = %.1e; sweep 1 = %.1e, sweep 2 = %.1e | w at floor (mean share) %.3f%s\n",
                prior, cf$n, cf$base, cf$tau, q, q, if (q > 0) max(o$d[seq_len(q)]) else NA, o$d[1], o$d[2], mean(o$b$w_floor),
                if (prior == "hs") sprintf(", tau2 at floor share %.2f", mean(o$b$tau2 <= 1e-5 * (1 + 1e-9))) else ""))
  }
cat("=== WRONG controls (in-memory edits of a copy of the banded text; the gate is: identical sweeps < 5) ===\n")
ctrl <- list(
  `HS precision without tau2 (ww instead of ww*tau2vec)` = list(c("bqtf_banded_factor(D, ww*tau2vec, cc)", "bqtf_banded_factor(D, ww, cc)"), "hs"),
  `noise scaled by sig2 instead of sqrt(sig2)` = list(c("mu + sqrt(sig2) * x", "mu + sig2 * x"), "both"),
  `mean from B without the 1/t2 factor (HS and Lap)` = list(c("B <- as.vector(sapply(split((Y-psi*vv)/vv, X), sum))/t2", "B <- as.vector(sapply(split((Y-psi*vv)/vv, X), sum))"), "both"),
  `solve direction L instead of Lt (guard left on)` = list(c("system = \"Lt\"", "system = \"L\""), "both"),
  `solve direction L instead of Lt (guard off)` = list(c("check = (k == 1L)", "check = FALSE"), "both", c("system = \"Lt\"", "system = \"L\"")))
for (nm in names(ctrl)) { ed <- ctrl[[nm]]
  l <- bl; for (e in c(list(ed[[1]]), if (length(ed) > 2) list(ed[[3]]))) { hit <- grep(e[1], l, fixed = TRUE); stopifnot(length(hit) >= 1L); l[hit] <- sub(e[1], e[2], l[hit], fixed = TRUE) }
  W <- mk_env(); eval(parse(text = l), envir = W)
  for (prior in if (ed[[2]] == "both") c("hs", "lap") else ed[[2]]) {
    o <- cmp(W, prior, 60L, "VS", 0.3, mc = 12L)
    if (!is.null(o$err)) cat(sprintf("WRONG %-55s %-3s: sampler stopped: %s\n", nm, prior, substr(o$err, 1, 90)))
    else cat(sprintf("WRONG %-55s %-3s: identical sweeps %d of 12; rel diff sweep 1 = %.1e, sweep 2 = %.1e\n", nm, prior, o$n_sweeps_equal, o$d[1], o$d[2]))
  }
}
cat("CHK_B_DONE\n")
