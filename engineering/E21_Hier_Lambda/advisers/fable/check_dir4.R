# E-21 adviser "fable": how far the experiment's direction 4 (eigen() on the assembled D'D) is from the true 4th mode (SVD of D).
source("/home/fb31/bqtf-wt-e21/engineering/E21_Hier_Lambda/advisers/fable/fable_lib.R")
for (n in c(1000L, 2000L)) { D <- fb_Dmat(n, 2L); s0 <- svd(D, nu = 0, nv = n); V0 <- s0$v[, c(n:(n - 2L), (n - 3L):1L)]; md <- fb_modes(n, 2L, 40L); Q <- md$U[, 1:3]
  cat(sprintf("n = %d | direction j vs true mode j, |cos|: %s\n", n, paste(sprintf("%.4f", abs(colSums(md$U[, 4:10] * V0[, 4:10]))), collapse = " ")))
  cat(sprintf("        | share of direction j lying in the null space: %s\n", paste(sprintf("%.1e", colSums(crossprod(Q, md$U[, 4:10])^2)), collapse = " ")))
  cat(sprintf("        | largest principal angle, span(first q directions) vs span(first q true modes): q=4 %.1e, q=40 %.1e; with the null space projected out of the directions: q=40 %.1e\n",
      acos(min(1, min(svd(crossprod(md$U[, 1:4], V0[, 1:4]))$d))), acos(min(1, min(svd(crossprod(md$U[, 1:40], V0[, 1:40]))$d))),
      acos(min(1, min(svd(crossprod(qr.Q(qr(cbind(Q, md$U[, 4:40] - Q %*% crossprod(Q, md$U[, 4:40])))), V0[, 1:40]))$d))))) }
