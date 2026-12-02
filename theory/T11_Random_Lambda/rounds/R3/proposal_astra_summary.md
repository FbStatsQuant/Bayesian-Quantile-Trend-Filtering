# Astra R3 proposal · PRE-REVIEW

Line numbers refer to the frozen source at `52474ba`.

| Item | Lines | Change |
|---|---|---|
| F1 | 1394, 1494 | Both Sobolev comparisons describe the exact-ALD result as an upper bound with no extra factor. |
| F2 | 126, 1467 | Scoped the polynomial rate to the beta-prime prior and cited the unlabelled proof pointer after V1. Gg meets the working-row window condition and illustrates why that condition alone is insufficient. |
| A1 | 1236 | Confined the exact-specification requirement to the proof of Lemma 1(c). |
| A5, F3 | 1148, 1155 | Identified the leading-term crossover and corrected the refined shift estimate to about 10⁴ at κ′ = κ. Compared the fixed-scale entries separately from the learned-scale entry of order 10¹⁶. The localization lower bound leaves the binding step undetermined. |
| A7 | 1201, 1219 | Oracle DET lies within the learned arms’ range in three of four comparisons. On VS at n = 250 its loss is somewhat higher. |
| A6 | 136, 1202, 1203 | Attributed the judgment that the benchmark slopes cannot be separated on the feasible grid to the plan. The write-up supplies no separation calculation. |

The R3 implementation entry precedes the original closing line 2993. All proofs, displayed statements and labels are unchanged.
