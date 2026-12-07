# Compare the structure of a real tiny joint_run.R output with a synthetic one (names, order, typeof, class, dim rank and dims).
# Usage: Rscript --vanilla compare_struct.R REAL.rds SYNTH.rds
a <- commandArgs(TRUE); r <- readRDS(a[1]); s <- readRDS(a[2])
d <- function(x) if (is.null(dim(x))) paste0("len ", length(x)) else paste(dim(x), collapse = "x")
cat("same names in same order:", identical(names(r), names(s)), "\n")
if (!identical(names(r), names(s))) { cat("only real:", setdiff(names(r), names(s)), "\nonly synth:", setdiff(names(s), names(r)), "\n") }
for (nm in union(names(r), names(s))) {
  x <- r[[nm]]; y <- s[[nm]]
  tr <- paste(typeof(x), class(x)[1], length(dim(x))); ts <- paste(typeof(y), class(y)[1], length(dim(y)))
  cat(sprintf("%-26s %-3s real %-28s %-16s | synth %-28s %s\n", nm, if (tr == ts) "ok" else "DIF", tr, d(x), ts, d(y)))
}
for (nm in names(r$task)) if (!identical(typeof(r$task[[nm]]), typeof(s$task[[nm]]))) cat("task field type differs:", nm, typeof(r$task[[nm]]), typeof(s$task[[nm]]), "\n")
