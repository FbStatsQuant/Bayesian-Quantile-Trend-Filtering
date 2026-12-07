import BQTF.RandLam.Reduction
import BQTF.RandLam.Denominator
import BQTF.RandLam.Localization
import BQTF.RandLam.Shells
import BQTF.RandLam.Main
import BQTF.RandLam.GammaPrior

/-!
# Random penalty: Theorem 1 (final assembly)

Owner: Opus CW.

* `rand_main_unit_theorem : RandMainUnitStatement`: Theorem 1 at `σ₀ = 1`, from the four
  interfaces (`Main.lean`);
* `rand_main_theorem : RandMainStatement`: **Theorem 1** (`thm:contraction`), by the reduction to
  `σ₀ = 1` (`Reduction.lean`, Appendix A.3);
* `rand_main_gamma_theorem : RandMainGammaStatement`: Theorem 1 for the truncated Gamma prior
  (`GammaPrior.lean`, Proposition `pf:prop:exprior`).
-/

namespace BQTF.RandLam

/-- Theorem 1 at unit scale. -/
theorem rand_main_unit_theorem : RandMainUnitStatement :=
  rand_main_unit_of_interfaces mixture_interface denominator_interface localization_interface
    shell_interface

/-- **Theorem 1** (`thm:contraction`), every fixed scale `σ₀ > 0`. -/
theorem rand_main_theorem : RandMainStatement :=
  rand_main_of_unit rand_main_unit_theorem

/-- **Theorem 1 for the prior `eq:hyperpriors`** (truncated Gamma). -/
theorem rand_main_gamma_theorem : RandMainGammaStatement :=
  rand_main_gamma_of rand_main_theorem trunc_gamma

end BQTF.RandLam
