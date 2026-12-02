# E-21 adviser "fable": agreement between two fits of the same posterior by different (all exact) samplers.
# Usage: Rscript compare.R <tagA> <tagB>     z = (mean_A - mean_B) / sqrt(var_A/ESS_A + var_B/ESS_B), ESS from coda per quantity.
a_ <- commandArgs(TRUE); dir <- "/home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable/out"
suppressPackageStartupMessages(library(coda)); ess <- function(v) as.numeric(effectiveSize(v))
r <- lapply(a_[1:2], function(t) readRDS(file.path(dir, paste0(t, ".rds"))))
zz <- function(x, y) { c(mean(x), mean(y), (mean(x) - mean(y)) / sqrt(var(x) / ess(x) + var(y) / ess(y)), ess(x), ess(y)) }
post <- function(x) x$lam_trace[(x$burn + 1):x$sweeps]
out <- rbind(`log lambda` = zz(log(post(r[[1]])), log(post(r[[2]]))))
for (j in 1:12) out <- rbind(out, zz(r[[1]]$Ctrace[, j], r[[2]]$Ctrace[, j]))
for (j in c(1, 4, 6, 8, 10, 12)) out <- rbind(out, zz(r[[1]]$Ctrace[, j]^2, r[[2]]$Ctrace[, j]^2))
rownames(out) <- c("log lambda", paste("mode", 1:12, "mean"), paste("mode", c(1, 4, 6, 8, 10, 12), "second moment"))
colnames(out) <- c(a_[1], a_[2], "z", "ESS_A", "ESS_B")
cat(sprintf("== %s vs %s ==\n", a_[1], a_[2])); print(signif(out, 3))
cat(sprintf("max |z| %.2f over %d quantities\n", max(abs(out[, 3])), nrow(out)))
