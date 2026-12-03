# E-T21 P3: core-h per result file from a `sacct -P -n -o JobID,TotalCPU` dump (allocation lines only), for proto_p3_read.R.
# Usage: Rscript --vanilla p3_cpu.R RUN_SCRIPT SACCT_TXT OUT_CSV     (RUN_SCRIPT = proto_p3_run_v1.R, sourced for proto_p3_tasks() only)
args <- commandArgs(TRUE); stopifnot(length(args) == 3L)
source(args[1])                                         # main is guarded by sys.nframe() == 0, so only the definitions load
tasks <- proto_p3_tasks()
x <- read.table(args[2], sep = "|", col.names = c("jobid", "cpu"), colClasses = "character")
x <- x[grepl("^[0-9]+_[0-9]+$", x$jobid), ]             # array tasks, allocation lines (no .batch / .extern)
secs <- function(s) { d <- 0; if (grepl("-", s)) { d <- as.numeric(sub("-.*", "", s)); s <- sub(".*-", "", s) }
  p <- as.numeric(strsplit(s, ":", fixed = TRUE)[[1]]); d * 86400 + sum(p * 60^(rev(seq_along(p)) - 1)) }
idx <- as.integer(sub(".*_", "", x$jobid)); stopifnot(!anyDuplicated(idx), all(idx %in% tasks$index))
out <- data.frame(file = paste0(tasks$id[match(idx, tasks$index)], ".rds"), coreh = vapply(x$cpu, secs, 0) / 3600, jobid = x$jobid)
write.csv(out[order(idx), ], args[3], row.names = FALSE)
cat(sprintf("%d result files, total %.3f core-h\n", nrow(out), sum(out$coreh)))
