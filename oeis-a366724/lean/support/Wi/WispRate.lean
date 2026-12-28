import WispDrift

namespace A366724.Wisp
open Polynomial Polynomial.Bivariate Orchid Filter
open scoped Topology
noncomputable section

open Lilt Stem
variable {a b c s T : ℝ} {n : ℤ} {x w : ℂ → ℂ}

theorem active (f : Wide a b c x w) (t : Cycle a b c (re x) (re w) T) (q : n ≠ 0)
    (e : vel w n s 0=0) : deriv (vel w n s) 0 ≠ 0 := by
  have nz : (n:ℂ) ≠ 0 := by exact_mod_cast q
  have k : w s=0 := by simpa [vel,nz] using e
  have l : Lilt.slope a b c (re x s) ≠ 0 := t.zero_slope (v:=s) (by simp [re,k])
  have b₁ : Lilt.slope (a:ℂ) b c (x s) ≠ 0 := by
    rw [← f.value]
    unfold Lilt.slope at l ⊢
    exact_mod_cast l
  rw [(velocity_deriv f n s).deriv]
  exact mul_ne_zero (mul_ne_zero (by norm_num) (pow_ne_zero _ nz)) b₁

theorem translated_short (f : Wide a b c x w) (t : Cycle a b c (re x) (re w) T)
    (q : n ≠ 0) (s : ℝ) : Short (drift x n s) := by
  have m := dr (f.active s).reg n
  have v := m.analyticOrderAt_deriv_add_one
  rw [analyticOrderAt_congr (drift_eq f n s)] at v
  refine ⟨m,?_⟩
  rw [← v]
  by_cases e : vel w n s 0=0
  · rw [(vel_reg f n s).analyticOrderAt_eq_one_of_zero_deriv_ne_zero e (active f t q e)]
    norm_num
  rw [analyticOrderAt_eq_zero.mpr (Or.inr e)]
  norm_num

theorem power_sign (n : ℤ) : (n.natAbs:ℂ)^2=(n:ℂ)^2 := by
  have k : ((n.natAbs:ℤ))^2=n^2 := by rw [Int.natCast_natAbs,sq_abs]
  have u := congrArg (fun a : ℤ ↦ (a:ℂ)) k
  simp only [Int.cast_pow,Int.cast_natCast] at u
  exact u

variable {A B D : ℚ}

theorem drift_point (h : Wide A B D x w) (s : ℝ) (n : ℤ) :
    ∀ᶠ z in 𝓝 (0:ℂ), HasDerivAt (drift x n s) (vel w n s z) z ∧
      HasDerivAt (vel w n s)
        (aeval (drift x n s z) (secondPoly A B D n.natAbs)) z ∧
      aeval (drift x n s z) (firstPoly A B D n.natAbs)=(vel w n s z)^2 := by
  have f := (h.active s).near
  push_cast at f
  filter_upwards [(line_shift n s).eventually f] with z t
  rw [first_apply,second_apply,power_sign]
  refine ⟨(t.fst.comp z (line_d n s z)).congr_deriv ?_,
    ((t.snd.comp z (line_d n s z)).const_mul (2*(n:ℂ))).congr_deriv ?_,?_⟩
  · unfold vel
    ring
  · unfold drift
    ring
  unfold vel drift
  rw [← t.energy]
  ring

end
end A366724.Wisp
#print axioms A366724.Wisp.translated_short
#print axioms A366724.Wisp.power_sign
#print axioms A366724.Wisp.drift_point

