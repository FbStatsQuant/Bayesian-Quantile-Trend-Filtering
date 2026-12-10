# E35 parity (PC): e35_run.R (method H, data "sim") must reproduce E33's committed air_run.R on the sealed n = 500 archive, given the same task.
# Run both runners on the same task first (see README.md), then:  Rscript --vanilla e35_parity.R AIR_RUN_OUT.rds E35_OUT.rds RESULT.txt
# PASS = identical() on every draw-derived field the two outputs share (the theta draws kept by E35_KEEP_DRAWS=1 included).
args <- commandArgs(trailingOnly = TRUE); stopifnot(length(args) == 3L)
a <- readRDS(args[1]); b <- readRDS(args[2]); stopifnot(is.na(a$error), is.na(b$error))
F <- c("y", "truth", "chain_seed", "lambda_start", "ell", "prior_args", "est", "median", "lo", "hi", "qgrid", "theta_thin", "theta_trace",
       "lambda_post", "sigma_post", "U_post", "loglik_post", "lambda_burn", "sigma_burn", "line_q", "line_q_burn", "line_lambda_tilde",
       "line_sigma_tilde", "acc_post", "delta_final", "ess_theta_full", "ess_theta_t30", "floor_share", "metrics", "md5")
chk <- vapply(F, function(f) !is.null(a[[f]]) && identical(a[[f]], b[[f]]), NA)
verdict <- if (all(chk)) "PASS" else "FAIL"
txt <- c(sprintf("E35 parity, air_run.R vs e35_run.R (task %s / %s): %s", a$task$task, b$task$task, verdict),
         paste(names(chk), chk, sep = " = ", collapse = "; "),
         sprintf("iter %d, burn %d; theta_thin %d x %d; MSE %.6g; acc %.4f; line_q %d; lambda~ %.6g; hosts %s / %s; %s", a$task$iter,
                 a$task$burn, nrow(b$theta_thin), ncol(b$theta_thin), b$metrics[["MSE"]], b$acc_post, b$line_q, b$line_lambda_tilde,
                 a$host, b$host, b$R),
         if (!is.null(b$gen_check)) paste("gen_check:", paste(names(b$gen_check), signif(b$gen_check, 4), sep = "=", collapse = " ")))
writeLines(txt, args[3]); cat(txt, sep = "\n"); quit(status = if (all(chk)) 0L else 1L)
