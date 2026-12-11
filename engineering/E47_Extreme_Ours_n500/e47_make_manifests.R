# E47 manifests (pure bookkeeping, no model compute). Seed is the slowest index, so partial results are balanced over designs and kappa.
#   e47_ind.csv   : 7,200 individual H fits   task,kappa,baseline,noise,tau,seed
#   e47_joint_k1e3.csv, e47_joint_k1e4.csv : 1,200 E30 joint chains each (6 designs x 100 seeds x chains 0-1), joint_run.R's format;
#     kappa lives in the harness_priors.R beside each joint_run.R copy (joint_k1e3/, joint_k1e4/), as E41.
TAUS <- c(.90, .93, .96, .97, .98, .99); B <- c("VS", "S"); Z <- c("Normal", "Mixed", "Beta")
g <- expand.grid(tau = TAUS, noise = Z, baseline = B, kappa = c(1e-3, 1e-4), seed = 1:100, KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
g$task <- sprintf("e47_H_k%s_%s_%s_t%02d_s%03d", ifelse(g$kappa == 1e-3, "1e3", "1e4"), g$baseline, g$noise, round(100 * g$tau), g$seed)
write.csv(g[c("task", "kappa", "baseline", "noise", "tau", "seed")], "e47_ind.csv", row.names = FALSE, quote = FALSE)
for (k in c("1e3", "1e4")) {
  j <- expand.grid(chain = 0:1, noise = Z, baseline = B, data_seed = 1:100, KEEP.OUT.ATTRS = FALSE, stringsAsFactors = FALSE)
  j$task <- sprintf("e47_J_k%s_%s_%s_s%03d_c%d", k, j$baseline, j$noise, j$data_seed, j$chain)
  m <- data.frame(task = j$task, arm = "P2", sampler = "e30", baseline = j$baseline, n = 500L, noise = j$noise, levels = paste(sprintf("%.2f", TAUS), collapse = ";"),
                  data_seed = j$data_seed, chain = j$chain, iter = 30000L, burn = 10000L, thin = 5L)
  write.csv(m, sprintf("e47_joint_k%s.csv", k), row.names = FALSE, quote = FALSE)
}
cat("ind", nrow(g), "| joint", 2 * 1200, "\n")
