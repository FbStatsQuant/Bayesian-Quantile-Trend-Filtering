# E32 T1 wrapper for engineering/E31_Engines/banded_unit_checks.R with the packages installed (private library via R_LIBS): evaluates the
# ORIGINAL file expression by expression (unchanged, its own load_sampler) up to, not including, the section header given as STOP
# ("iv" = stop before the timing section, so (i)-(iii) are gated even if (iv) would run long). Then applies the file's own failure rule.
# Usage: Rscript --vanilla run_banded_upto.R CODE STOP
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 2L); code <- normalizePath(args[1], mustWork = TRUE); stopsec <- args[2]
f <- file.path(code, "E31_Engines", "banded_unit_checks.R")
cat("sha256", system2("sha256sum", shQuote(c(f, file.path(code, "E31_Engines", "BQTF-function_banded.R"),
    file.path(code, "Extreme_Onizuka", "source", "BQTF-function.R"), file.path(code, "E31_Engines", "common_cycle.R"))), stdout = TRUE), sep = "\n")
for (p in c("GIGrvg", "invgamma", "MCMCpack", "Bessel", "MASS")) cat(sprintf("pkg %-9s %s %s\n", p, requireNamespace(p, quietly = TRUE),
    tryCatch(paste(packageVersion(p), dirname(find.package(p))), error = function(e) "")))
ex <- parse(f, keep.source = FALSE)
stop_at <- which(vapply(ex, function(e) is.call(e) && identical(e[[1L]], quote(cat)) && is.character(e[[2L]]) && grepl(sprintf("^=== \(%s\)", stopsec), e[[2L]]), TRUE))
stopifnot(length(stop_at) == 1L)
commandArgs <- function(trailingOnly = FALSE) if (trailingOnly) code else base::commandArgs(FALSE)
t0 <- proc.time()[["elapsed"]]
for (i in seq_len(stop_at - 1L)) eval(ex[[i]], envir = globalenv())
cat(sprintf("T1: sections before (%s) done in %.1f s; %d failure(s)%s\n", stopsec, proc.time()[["elapsed"]] - t0, length(failures),
            if (length(failures)) paste0(": ", paste(failures, collapse = "; ")) else ""))
if (length(failures)) quit(status = 1L)
cat(sprintf("BANDED_UNIT_CHECKS_UPTO_%s_SUCCESS\n", toupper(stopsec)))
