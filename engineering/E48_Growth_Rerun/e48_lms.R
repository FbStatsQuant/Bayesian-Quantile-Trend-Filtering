# E48 LMS benchmark: gamlss::lms per sex on the Fifth Dutch Growth Study heights (fdgs.csv, missing heights dropped), centiles
# 10/30/50/70/90 evaluated on the paper's grid ages 0, 0.1, ..., 22 (221 points, the grid of the published LMS panels).
# The published LMS calls were never committed (HQ audit 2026-12-02, item 8). The paper text says: "Box-Cox Cole-Green ... the lms
# function of the gamlss package", so the PRIMARY spec is families = "BCCGo", trans.x = FALSE (gamlss defaults otherwise). A second
# spec (lms's default family set, trans.x = FALSE; lms then picks by GAIC) is also fitted and saved for comparison.
# Note: applications/Growth/Others/lms_centiles_boys7482*.csv are NOT this benchmark (7,303 boys, 217 slots, centiles 3-97: another data set).
# Usage: Rscript --vanilla e48_lms.R FDGS.csv OUTDIR [REFDIR]
#   REFDIR: folder with paper_lms_<sex>s.csv (curves recovered from the paper's vector figures); when present, |new - paper| is reported.
# Env: E48_RLIB (optional) = a private library to put first on .libPaths() (e.g. for a local test on a machine without gamlss).
# Output: OUTDIR/lms_<sex>.csv (primary; columns age, q10, q30, q50, q70, q90), lms_<sex>_<spec>.csv (every spec), lms_meta.csv,
#         vs_paper_lms.csv (when REFDIR is given).
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) >= 2L)
fdgs <- args[1]; out <- args[2]; refdir <- if (length(args) >= 3L) args[3] else NA_character_
rl <- Sys.getenv("E48_RLIB"); if (nzchar(rl)) .libPaths(c(rl, .libPaths()))
suppressPackageStartupMessages(library(gamlss))
dir.create(out, showWarnings = FALSE, recursive = TRUE)
TAUS <- c(.1, .3, .5, .7, .9); XG <- round(seq(0, 22, by = 0.1), 1); N_EXP <- c(boy = 4817L, girl = 5190L)
SPECS <- list(bccgo = list(families = "BCCGo", trans.x = FALSE), default = list(families = c("BCCGo", "BCPEo", "BCTo"), trans.x = FALSE))
PRIMARY <- "bccgo"
d0 <- read.csv(fdgs)
meta <- NULL; vsp <- NULL
for (s in c("boy", "girl")) {
  d <- d0[d0$sex == s & !is.na(d0$hgt), c("age", "hgt")]; stopifnot(nrow(d) == N_EXP[[s]])
  P <- NULL
  if (!is.na(refdir)) { f <- file.path(refdir, sprintf("paper_lms_%ss.csv", s))
    if (file.exists(f)) { p <- read.csv(f); P <- sapply(1:5, function(k) p$cm[p$curve == k]); if (!identical(dim(P), c(length(XG), 5L))) P <- NULL } }
  for (nm in names(SPECS)) {
    sp <- SPECS[[nm]]; t0 <- proc.time()[["elapsed"]]
    log <- capture.output(m <- lms(hgt, age, data = d, families = sp$families, trans.x = sp$trans.x, plot = FALSE))
    C <- as.matrix(centiles.pred(m, xname = "age", xvalues = XG, cent = 100 * TAUS, data = d, power = m$power)[, -1])
    stopifnot(identical(dim(C), c(length(XG), 5L)), all(is.finite(C)))
    tab <- data.frame(age = XG, C); names(tab) <- c("age", paste0("q", 100 * TAUS))
    write.csv(tab, file.path(out, sprintf("lms_%s_%s.csv", s, nm)), row.names = FALSE)
    if (nm == PRIMARY) write.csv(tab, file.path(out, sprintf("lms_%s.csv", s)), row.names = FALSE)
    ncr <- sum(C[, -1] < C[, -5])
    meta <- rbind(meta, data.frame(sex = s, spec = nm, primary = nm == PRIMARY, n = nrow(d), family = m$family[1],
      power = if (is.null(m$power)) NA_real_ else m$power, trans_x = sp$trans.x, df_mu = m$mu.df, df_sigma = m$sigma.df,
      df_nu = if (is.null(m$nu.df)) NA_real_ else m$nu.df, df_tau = if (is.null(m$tau.df)) NA_real_ else m$tau.df,
      gdev = deviance(m), aic = AIC(m), crossings = ncr, seconds = proc.time()[["elapsed"]] - t0,
      gamlss = as.character(packageVersion("gamlss")), gamlss_dist = as.character(packageVersion("gamlss.dist")), R = R.version.string))
    cat(sprintf("%s %-8s fam %-6s power %s | crossings %d | %.0f s\n", s, nm, m$family[1], format(m$power), ncr, tail(meta$seconds, 1)))
    if (!is.null(P)) {
      D <- abs(C - P)
      for (b in list(c("ages 1-18", 1, 18), c("age < 1", 0, 0.95), c("age > 18", 18.05, 22), c("all", 0, 22))) {
        i <- XG >= as.numeric(b[2]) - 1e-9 & XG <= as.numeric(b[3]) + 1e-9; w <- which(D[i, , drop = FALSE] == max(D[i, ]), arr.ind = TRUE)[1, ]
        vsp <- rbind(vsp, data.frame(sex = s, spec = nm, band = b[1], max = max(D[i, ]), median = median(D[i, ]),
          at_age = XG[i][w[1]], at_tau = TAUS[w[2]]))
      }
      cat(sprintf("   |new - paper LMS| max %.3f cm, median %.3f cm (ages 1-18 max %.3f)\n", max(D), median(D), max(D[XG >= 1 & XG <= 18, ])))
    }
  }
}
write.csv(meta, file.path(out, "lms_meta.csv"), row.names = FALSE)
if (!is.null(vsp)) write.csv(vsp, file.path(out, "vs_paper_lms.csv"), row.names = FALSE)
print(meta[, c("sex", "spec", "family", "power", "df_mu", "df_sigma", "df_nu", "df_tau", "crossings", "gamlss")], row.names = FALSE)
if (!is.null(vsp)) print(vsp, digits = 3, row.names = FALSE)
