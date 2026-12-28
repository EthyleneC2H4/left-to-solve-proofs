import Mathlib.Analysis.Polynomial.MahlerMeasure
import Mathlib.Data.Nat.Choose.Bounds
import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

namespace A366724.Myrtle
open Polynomial Polynomial.Bivariate
noncomputable section

open Real
theorem circle {p : Polynomial ℂ} {u : ℝ} (s : 1 ≤ u)
    (h : ∀ z : ℂ, ‖z‖=1 → ‖p.eval z‖ ≤ u) : p.mahlerMeasure ≤ u := by
  by_cases n : p=0
  · rw [n,mahlerMeasure_zero];exact zero_le_one.trans s
  rw [mahlerMeasure,if_pos n,← Real.le_log_iff_exp_le (lt_of_lt_of_le zero_lt_one s),
    logMahlerMeasure_def]
  apply circleAverage_mono_on_of_le_circle
  · exact (analyticOnNhd_id.aeval_polynomial p).meromorphicOn.circleIntegrable_log_norm
  intro z r
  have e : ‖z‖=1 := by simpa using r
  rcases eq_zero_or_norm_pos (p.eval z) with k|k
  · rw [k,norm_zero,log_zero];exact log_nonneg s
  exact Real.log_le_log k (h z e)

theorem size_coeff (n : ℕ) (p : Polynomial ℂ) :
    ‖p.coeff n‖ ≤ 2^p.natDegree*p.mahlerMeasure := by
  apply (p.norm_coeff_le_choose_mul_mahlerMeasure n).trans
  apply mul_le_mul_of_nonneg_right _ p.mahlerMeasure_nonneg
  exact_mod_cast Nat.choose_le_two_pow p.natDegree n

theorem bound_pair (i j : ℕ) (p q : Polynomial ℂ) :
    ‖p.coeff i*q.coeff j‖ ≤ 2^(p.natDegree+q.natDegree)*(p*q).mahlerMeasure := by
  rw [norm_mul,mahlerMeasure_mul,pow_add]
  apply (mul_le_mul (size_coeff i p) (size_coeff j q) (norm_nonneg _)
    (mul_nonneg (by positivity) p.mahlerMeasure_nonneg)).trans
  exact le_of_eq (by ring)

theorem upper {p : Polynomial ℂ} {U : ℝ} {d : ℕ} (h : p.natDegree ≤ d)
    (u : 0 ≤ U) (k : ∀ i, ‖p.coeff i‖ ≤ U) : p.mahlerMeasure ≤ (d+1:ℝ)*U := by
  apply p.mahlerMeasure_le_sum_norm_coeff.trans
  unfold Polynomial.sum
  have r := Finset.sum_le_card_nsmul p.support (fun i ↦ ‖p.coeff i‖) U (fun i _ ↦ k i)
  rw [nsmul_eq_mul] at r
  apply r.trans
  apply mul_le_mul_of_nonneg_right _ u
  have m : p.support.card ≤ d+1 := by
    have s := Finset.card_le_card (supp_subset_range_natDegree_succ (p:=p))
    rw [Finset.card_range] at s
    omega
  exact_mod_cast m

end
end A366724.Myrtle
#print axioms A366724.Myrtle.circle
#print axioms A366724.Myrtle.bound_pair
#print axioms A366724.Myrtle.upper
