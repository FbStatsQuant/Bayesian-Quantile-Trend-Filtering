# H01 check: result (job 3051868, NOTS, 2026-12-03 09:42–09:47 CT; elapsed 4 min 40 s, 1 CPU)

**PASSED.** These are the outcomes of the check job, whose full log is below:

- **Test 10:** passes on the H01-patched kernel (sha256 ce4cf22c...).
- **Far-breakpoint regression:** the patched kernel matches the exact interval probabilities (chi-square p = 0.151). The old formula (hook 2) fails (p = 0), with P(t<-2) = 0.226 against an exact 0.150.
- **v1 impact:** 0 of 23,100 paired draws differ between the patched and the old formula. The draws were taken at the v1 posterior-mean states of P2 and G in all four cells, along every line direction (min |u_i| 5.5e-08). **The v1 results are unaffected by H01.**

## Log

```
[2026-12-03T09:42:35-06:00] host=bb2u13c1 job=3051868
kernel sha256: ce4cf22ca7a48e1dab5fb65aa52777687dcb57198f36449708f846f24c159ad1  ~/BQTF/runs/E-T21-H01-20261203/code/method/individual/prox_admm_metric.cpp 
== test 10: cap fix (square-root metric, collapsed line draws) ==
   (a) LL' = P: 4.1e-16, L = chol(P)': 1.2e-15
   (b) lambda 1e+04 (c 1.5e+08): null-space block relative error 1.5e-14
   (b) lambda 1e+06 (c 1.5e+12): null-space block relative error 2.0e-12
   (b) lambda 1e+08 (c 1.5e+16): null-space block relative error 1.1e-10
   (c) sqrt vs branch kernel: |T| 5.4e-09, |prop| 5.4e-09, rel q_fwd 3.6e-13, rel q_rev 5.0e-09
   (d) uncapped metric, n = 5, lambda = 2e4: correct | acc 0.68 | max |mean z| 1.59 | max |sd z| 2.56
   (d) uncapped metric, n = 5, lambda = 2e4: WRONG   | acc 0.59 | max |mean z| 1.06 | max |sd z| 94.74
   (e) line draws alone, n = 3: correct | max |mean z| 0.77 | max |sd z| 0.31
   (e) line draws alone, n = 3: WRONG   | max |mean z| 43.20 | max |sd z| 41.39
   (f) sweep order, n = 4: correct     | IS ESS 72529 | max |mean z| 1.86 | max |sd z| 2.20 | E lambda 2.832 vs 2.830 (z 0.19)
   (f) sweep order, n = 4: WRONG order | IS ESS 72529 | max |mean z| 2.23 | max |sd z| 4.75 | E lambda 3.105 vs 2.830 (z 12.06)
   (g) gibbs_pmala_aug(metric_sqrt, line_q = 3), n = 4 | IS ESS 118846 | acc 0.45 | max |mean z| 2.08 | max |sd z| 1.70 | E lambda 2.976 vs 2.984 (z 0.88) | E sigma 0.3514 vs 0.3518 (z 0.99)
   (h) far breakpoint (u_3 = -1.6e-17): P(-1 < t < 1) 0.4875 vs quadrature 0.4866 (z 0.81)
   (i) truncation [-0.3, 0.4]: mean -0.2749 vs -0.2747, sd 0.0236 vs 0.0236 | z 2.78 / 1.17 | out of range 0
   (i) truncation [-Inf, 0.1]: mean -0.5857 vs -0.5856, sd 0.0813 vs 0.0811 | z 0.75 / 0.60 | out of range 0
   (i) truncation [-0.2, Inf]: mean -0.1796 vs -0.1796, sd 0.0204 vs 0.0205 | z 0.47 / 0.51 | out of range 0
   (j) production loop: line sweeps 280 (expected 280) | max metric c 3.06e+10 (old cap 1e8) | median psi/sigma 2.6e+03
test 10 passed
== H01 (2): far-breakpoint line (breakpoints -5e16, -2, -1, 1; slopes 1.5, 1.5, 0.5, -0.5, -1.5) ==
   patched           | P(t<-2) 0.1498 (exact 0.1497) | interval freqs 0.1498/0.2923/0.4686/0.0894 | chi-sq p = 0.151 | min t -8.45
   WRONG (old, hook 2) | P(t<-2) 0.2258 (exact 0.1497) | interval freqs 0.2258/0.2658/0.4269/0.0815 | chi-sq p = 0 | min t -10.3
== H01 (3): v1 impact at the v1 posterior-mean states (paired draws, patched vs old formula) ==
   P2 VS n1000 | q 46, lambda 1.45e+04, sigma 0.139 | min |u_i| over directions 2.53e-06 | paired draws 2300, differing 0
   G VS n1000 | q 51, lambda 9.77e+03, sigma 0.138 | min |u_i| over directions 2.53e-06 | paired draws 2550, differing 0
   P2 S n1000 | q 14, lambda 5.76e+05, sigma 0.138 | min |u_i| over directions 1.49e-05 | paired draws 700, differing 0
   G S n1000 | q 43, lambda 1.77e+04, sigma 0.138 | min |u_i| over directions 2.53e-06 | paired draws 2150, differing 0
   P2 VS n4000 | q 50, lambda 4.36e+05, sigma 0.137 | min |u_i| over directions 5.53e-08 | paired draws 2500, differing 0
   G VS n4000 | q 121, lambda 4.62e+04, sigma 0.137 | min |u_i| over directions 5.53e-08 | paired draws 6050, differing 0
   P2 S n4000 | q 16, lambda 2.36e+07, sigma 0.137 | min |u_i| over directions 1.26e-06 | paired draws 800, differing 0
   G S n4000 | q 121, lambda 4.61e+04, sigma 0.137 | min |u_i| over directions 5.53e-08 | paired draws 6050, differing 0
== H01 (3) total: 0 of 23100 paired draws differ between the patched and the old formula ==
H01 check done
[2026-12-03T09:47:14-06:00] exit=0
```
