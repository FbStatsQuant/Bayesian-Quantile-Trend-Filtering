# E39 manifests (clerical; run from engineering/E39_Production). Columns: task,method,baseline,noise,n,tau,seed.
#   e39_part1_ours.csv : H on VS and S x {Normal, Beta, Mixed} x n {500, 1000, 2000} x tau {.05 .25 .50 .75 .95} x seeds 1-100 = 9,000 (longest n first)
#   e39_part2_air.csv  : {H, ONZ_HS, ONZ_LAP, ADMM} x AIR x n {500, 1000, 2000} x tau {.01 .05 .10} x seeds 1-100 = 3,600 (longest first)
#   e39_smoke.csv      : H VS Normal n500 .50 s1; H S Beta n500 .95 s1; H / ONZ_HS / ONZ_LAP / ADMM AIR n500 .05 s1 (6 rows)
row <- function(m, b, z, n, t, s) data.frame(task = sprintf("e39_%s_%s_%s_n%04d_t%02d_s%03d", b, m, z, n, round(100 * t), s),
  method = m, baseline = b, noise = z, n = n, tau = sprintf("%.2f", t), seed = s)
g1 <- expand.grid(seed = 1:100, tau = c(.05, .25, .50, .75, .95), noise = c("Normal", "Beta", "Mixed"), baseline = c("VS", "S"), n = c(2000L, 1000L, 500L), stringsAsFactors = FALSE)
P1 <- row("H", g1$baseline, g1$noise, g1$n, g1$tau, g1$seed)
g2 <- expand.grid(seed = 1:100, tau = c(.01, .05, .10), method = c("H", "ADMM", "ONZ_LAP", "ONZ_HS"), n = c(2000L, 1000L, 500L), stringsAsFactors = FALSE)
P2 <- row(g2$method, "AIR", "air", g2$n, g2$tau, g2$seed)
SM <- rbind(row("H", "VS", "Normal", 500L, .50, 1L), row("H", "S", "Beta", 500L, .95, 1L), row(c("H", "ONZ_HS", "ONZ_LAP", "ADMM"), "AIR", "air", 500L, .05, 1L))
stopifnot(nrow(P1) == 9000L, nrow(P2) == 3600L, !anyDuplicated(c(P1$task, P2$task)), all(SM$task %in% c(P1$task, P2$task)))
for (x in list(list(P1, "e39_part1_ours.csv"), list(P2, "e39_part2_air.csv"), list(SM, "e39_smoke.csv"))) write.csv(x[[1]], x[[2]], row.names = FALSE, quote = FALSE)
print(table(P1$baseline, P1$n)); print(table(P2$method, P2$n))
