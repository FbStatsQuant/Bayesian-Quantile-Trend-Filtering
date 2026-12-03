# E-T21 P2 lead: v1 post-processing helpers (base R; run in a Slurm job on NOTS, never on a login node).
# Usage: Rscript --vanilla p2_v1_prep.R RUN_DIR SACCT_TXT
#   SACCT_TXT: `sacct -j <jobs> --format=JobID%20,TotalCPU -P -n` (batch steps used). Job ids per runner are listed in JOBS below.
# Writes RUN_DIR/read/coreh.csv (file,coreh), then prints a v1 lambda-drift diagnostic for the v2 spec:
#   per chain: lambda~ at burn-in end (median over the second half of the post-warm burn-in, the line rule's window), the retained median,
#   their ratio, and the retained lambda median per quarter (draws 1-5000, ..., 15001-20000) as a drift check; plus a data identity check
#   (truth vectors of VS and S differ at each n).
args <- commandArgs(TRUE); stopifnot(length(args) == 2L)
run <- args[1]; sx <- read.table(args[2], sep = "|", header = FALSE, stringsAsFactors = FALSE, fill = TRUE)[, 1:2]
names(sx) <- c("jobid", "cpu")
source(file.path(run, "proto1g5_run_v1.R"))          # defines proto1_tasks() and proto1g5_tasks(); main block does not run when sourced
JOBS <- list(proto1 = c("3051483", "3051509", "3051510"), g5 = c("3051674", "3051675"))
secs <- function(s) {                                 # Slurm TotalCPU: [D-]HH:MM:SS, HH:MM:SS, MM:SS.mmm
  d <- 0; if (grepl("-", s)) { d <- as.numeric(sub("-.*", "", s)); s <- sub(".*-", "", s) }
  p <- as.numeric(strsplit(s, ":", fixed = TRUE)[[1]]); p <- c(rep(0, 3 - length(p)), p); d * 86400 + sum(p * c(3600, 60, 1)) }
b <- sx[grepl("[.]batch$", sx$jobid), ]
b$job <- sub("_.*", "", b$jobid); b$idx <- as.integer(sub("^[0-9]+_([0-9]+)[.]batch$", "\\1", b$jobid))
b$coreh <- vapply(b$cpu, secs, 0) / 3600
t1 <- proto1_tasks(); t5 <- proto1g5_tasks()
b$file <- ifelse(b$job %in% JOBS$proto1, t1$id[match(b$idx, t1$index)], ifelse(b$job %in% JOBS$g5, t5$id[match(b$idx, t5$index)], NA))
b <- b[!is.na(b$file), ]; b$file <- paste0(b$file, ".rds"); stopifnot(!anyDuplicated(b$file))
dir.create(file.path(run, "read"), showWarnings = FALSE)
write.csv(b[, c("file", "coreh")], file.path(run, "read", "coreh.csv"), row.names = FALSE)
cat(sprintf("coreh.csv: %d rows, total %.3f core-h\n", nrow(b), sum(b$coreh)))
fs <- c(list.files(file.path(run, "out"), "[.]rds$", full.names = TRUE), list.files(file.path(run, "out_g5"), "[.]rds$", full.names = TRUE))
miss <- setdiff(basename(fs), b$file); if (length(miss)) cat("NOTE: no core-h for", miss, "\n")
cat("\n== lambda drift (v1): lambda~burn = median over the 2nd half of post-warm burn-in; quarters = retained draws in 4 blocks of 5000\n")
for (f in sort(fs)) {
  r <- readRDS(f); lam <- r$lambda_post; qs <- vapply(split(lam, rep(1:4, each = length(lam) / 4)), median, 0)
  cat(sprintf("%-22s q %3d | lambda~burn %.4g | retained median %.4g | burn/retained %.3f | quarters %s | Q4/Q1 %.3f | guard %d\n",
    r$id, r$line_q, r$line_lambda_tilde, median(lam), r$line_lambda_tilde / median(lam),
    paste(formatC(qs, digits = 4, format = "g"), collapse = " "), qs[4] / qs[1], r$n_sigma_guard))
}
cat("\n== data identity: truth vectors differ between VS and S at each n (G chain 0, seed 1)\n")
for (n in c(1000, 4000)) {
  a <- readRDS(file.path(run, "out", sprintf("G_VS_n%04d_s1_ch0.rds", n))); s <- readRDS(file.path(run, "out", sprintf("G_S_n%04d_s1_ch0.rds", n)))
  cat(sprintf("n %d: identical truth %s | max |truth diff| %.4g | VS sd %.4g S sd %.4g\n", n, identical(a$truth, s$truth),
    max(abs(a$truth - s$truth)), sd(a$truth), sd(s$truth)))
}
