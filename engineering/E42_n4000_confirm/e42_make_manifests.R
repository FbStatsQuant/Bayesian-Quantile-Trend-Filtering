# E42 manifests (clerical). Run from engineering/E42_n4000_confirm. Columns as E38: task,method,baseline,noise,n,tau,seed,kappa.
#   A (ADMM with the fix, seed 1): VS and S x 3 noises x 5 tau at n = 500/1000/2000 (the E39 check), S at n = 4000 (15), air n = 4000 (3) = 108.
#   B (seed 2, n = 4000): H+P2 kappa 1e-4 (33), H+P2 kappa 1e-3 (33), ONZ_HS on VS (15), ADMM with the fix on S and air (18) = 99.
TAU <- c(.05, .25, .50, .75, .95); AT <- c(.01, .05, .10); NZ <- c("Normal", "Mixed", "Beta")
row <- function(method, b, z, n, t, s, k = "") data.frame(task = sprintf("e42_%s_%s_%s_n%d_t%02d_s%d%s", b, method, z, n, round(100 * t), s,
  if (nzchar(k)) paste0("_k", k) else ""), method = method, baseline = b, noise = z, n = n, tau = sprintf("%.2f", t), seed = s, kappa = k)
A <- rbind(do.call(rbind, lapply(c(500L, 1000L, 2000L), function(n) do.call(rbind, lapply(c("VS", "S"), function(b)
         do.call(rbind, lapply(NZ, function(z) do.call(rbind, lapply(TAU, function(t) row("ADMM", b, z, n, t, 1L))))))))),
     do.call(rbind, lapply(NZ, function(z) do.call(rbind, lapply(TAU, function(t) row("ADMM", "S", z, 4000L, t, 1L))))),
     do.call(rbind, lapply(AT, function(t) row("ADMM", "AIR", "air", 4000L, t, 1L))))
H33 <- function(k) rbind(do.call(rbind, lapply(c("VS", "S"), function(b) do.call(rbind, lapply(NZ, function(z) do.call(rbind, lapply(TAU, function(t) row("H", b, z, 4000L, t, 2L, k))))))),
                         do.call(rbind, lapply(AT, function(t) row("H", "AIR", "air", 4000L, t, 2L, k))))
B <- rbind(H33("1e-4"), H33("1e-3"),
           do.call(rbind, lapply(NZ, function(z) do.call(rbind, lapply(TAU, function(t) row("ONZ_HS", "VS", z, 4000L, t, 2L))))),
           do.call(rbind, lapply(NZ, function(z) do.call(rbind, lapply(TAU, function(t) row("ADMM", "S", z, 4000L, t, 2L))))),
           do.call(rbind, lapply(AT, function(t) row("ADMM", "AIR", "air", 4000L, t, 2L))))
stopifnot(nrow(A) == 108L, nrow(B) == 99L, !anyDuplicated(c(A$task, B$task)))
write.csv(A, "e42_A_admm_s1.csv", row.names = FALSE, quote = FALSE); write.csv(B, "e42_B_s2.csv", row.names = FALSE, quote = FALSE)
print(table(A$baseline, A$n)); print(table(B$method, B$baseline, B$kappa))
