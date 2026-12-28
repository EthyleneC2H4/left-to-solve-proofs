import StemDouble

namespace A366724.Stem
open Lilt
noncomputable section

structure Unit (a b c : ℂ) : Prop where
  left : ‖a‖ ≤ 1
  mid : ‖b‖ ≤ 1
  right : ‖c‖ ≤ 1

variable {a b c p q : ℂ} {u v : ℝ}
theorem first (s : Unit a b c) (h : ‖p‖ ≤ u) (k : ‖q‖ ≤ v) :
    ‖high a b c p q‖ ≤ 4*u*(v^3+u*v^2+u^2*v+u^3) := by
  have x : 0 ≤ u := (norm_nonneg _).trans h
  have y : 0 ≤ v := (norm_nonneg _).trans k
  have e : ‖4*p‖ ≤ 4*u := by rw [norm_mul];norm_num;linarith
  have g (t z : ℂ) {w : ℝ} (f : ‖t‖ ≤ 1) (j : ‖z‖ ≤ w) : ‖t*z‖ ≤ w :=
    (norm_mul_le _ _).trans ((mul_le_of_le_one_left (norm_nonneg _) f).trans j)
  unfold high
  apply (norm_mul_le _ _).trans
  apply mul_le_mul e _ (norm_nonneg _) (by positivity)
  apply (norm_add_le _ _).trans
  apply add_le_add _ (g _ _ s.right (by rw [norm_pow];gcongr))
  apply (norm_add_le _ _).trans
  apply add_le_add _ ?_
  · apply (norm_add_le _ _).trans
    apply add_le_add
    · rw [norm_pow];gcongr
    rw [mul_assoc]
    exact g _ _ s.left (by rw [norm_mul,norm_pow];gcongr)
  rw [mul_assoc]
  exact g _ _ s.mid (by rw [norm_mul,norm_pow];gcongr)

theorem second (s : Unit a b c) (h : ‖p‖ ≤ u) (k : ‖q‖ ≤ v) :
    ‖low a b c p q‖ ≤ (v^2+u^2)^2+4*u^2*(2*u*v+u^2) := by
  have x : 0 ≤ u := (norm_nonneg _).trans h
  have y : 0 ≤ v := (norm_nonneg _).trans k
  have g (t : ℂ) (f : ‖t‖ ≤ 1) : ‖t*p^2‖ ≤ u^2 := by
    rw [norm_mul,norm_pow]
    exact (mul_le_of_le_one_left (by positivity) f).trans (by gcongr)
  unfold low
  apply (norm_sub_le _ _).trans
  apply add_le_add
  · rw [norm_pow]
    apply pow_le_pow_left₀ (norm_nonneg _)
    exact (norm_sub_le _ _).trans (add_le_add (by rw [norm_pow];gcongr) (g _ s.mid))
  apply (norm_mul_le _ _).trans
  apply mul_le_mul _ _ (norm_nonneg _) (by positivity)
  · rw [mul_assoc,norm_mul]
    have t := g _ s.right
    norm_num
    simpa only [norm_mul,norm_pow] using t
  exact (norm_add_le _ _).trans (add_le_add (by
    rw [norm_mul,norm_mul]
    norm_num
    gcongr) (g _ s.left))

end
end A366724.Stem
#print axioms A366724.Stem.first
#print axioms A366724.Stem.second
