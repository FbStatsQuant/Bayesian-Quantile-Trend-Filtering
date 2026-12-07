# E32 T1 wrapper for engineering/E31_Engines/banded_unit_checks.R on the PC (the file is not changed).
# GIGrvg, invgamma and MCMCpack are NOT installed on the PC and nothing was installed. Parts (i) band checks and (ii) the conditional
# theta draw do not call rgig / rinvgamma (they use bqtf_banded_D / _factor / _draw, solve and MASS::mvrnorm only), so this wrapper
# evaluates the original file expression by expression up to (but not including) "=== (iii) smoke", with load_sampler() replaced by a
# copy whose library() stub also skips those three packages and binds rgig / rinvgamma to functions that stop() if ever called
# (so a hidden dependency cannot pass silently). Parts (iii) smoke and (iv) timing call the full samplers and are NOT run here.
# Usage: Rscript --vanilla run_banded_i_ii.R CODE   (CODE = snapshot with E31_Engines/ and Extreme_Onizuka/source/)
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 1L); code <- normalizePath(args[1], mustWork = TRUE)
f <- file.path(code, "E31_Engines", "banded_unit_checks.R")
cat("sha256", system2("sha256sum", shQuote(c(f, file.path(code, "E31_Engines", "BQTF-function_banded.R"),
    file.path(code, "Extreme_Onizuka", "source", "BQTF-function.R"), file.path(code, "E31_Engines", "common_cycle.R"))), stdout = TRUE), sep = "\n")
ex <- parse(f, keep.source = FALSE)
stop_at <- which(vapply(ex, function(e) is.call(e) && identical(e[[1L]], quote(cat)) && is.character(e[[2L]]) && grepl("^=== \(iii\)", e[[2L]]), TRUE))
stopifnot(length(stop_at) == 1L)
load_sampler_pc <- function(path) {
  env <- new.env(parent = globalenv())
  env$library <- function(package, ...) {
    pkg <- as.character(substitute(package))
    if (pkg %in% c("Bessel", "GIGrvg", "invgamma", "MCMCpack") && !requireNamespace(pkg, quietly = TRUE)) return(invisible(NULL))
    suppressPackageStartupMessages(base::library(pkg, character.only = TRUE))
  }
  env$rgig <- function(...) stop("rgig called: GIGrvg not installed on the PC")
  env$rinvgamma <- function(...) stop("rinvgamma called: invgamma/MCMCpack not installed on the PC")
  sys.source(path, envir = env); env
}
commandArgs <- function(trailingOnly = FALSE) if (trailingOnly) code else base::commandArgs(FALSE)
t0 <- proc.time()[["elapsed"]]
for (i in seq_len(stop_at - 1L)) {
  e <- ex[[i]]; eval(e, envir = globalenv())
  if (is.call(e) && identical(e[[1L]], quote(`<-`)) && identical(e[[2L]], quote(load_sampler))) assign("load_sampler", load_sampler_pc, envir = globalenv())
}
cat(sprintf("T1: parts (i)-(ii) done in %.1f s; %d failure(s)%s\n", proc.time()[["elapsed"]] - t0, length(failures),
            if (length(failures)) paste0(": ", paste(failures, collapse = "; ")) else ""))
cat("T1: parts (iii) smoke and (iv) timing NOT RUN (GIGrvg, invgamma, MCMCpack not installed on the PC)\n")
if (length(failures)) quit(status = 1L)
cat("BANDED_UNIT_CHECKS_I_II_SUCCESS\n")
