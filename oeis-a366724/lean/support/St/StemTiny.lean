import StemGrow
import LiltReflect

namespace A366724.Stem
open Lilt
noncomputable section

open Filter
open scoped Topology

variable {x w : ℂ → ℂ} {a b c : ℂ}

theorem small_seed (s : Seed a b c x w) : ∀ᶠ t in 𝓝 (0:ℂ), ‖x t‖ ≤ 2*‖t‖^2 := by
  have e := s.vel.analyticOrderAt_eq_one_of_zero_deriv_ne_zero s.w0
    (by rw [(seed_slope s).deriv];norm_num)
  have o : analyticOrderAt w 0 = ((1:ℕ):ℕ∞) := by simpa only [Nat.cast_one] using e
  obtain ⟨g,h,_,v⟩ := s.vel.analyticOrderAt_eq_natCast.mp o
  simp only [sub_zero,pow_one,smul_eq_mul] at v
  have j := (seed_slope s).unique
    (((hasDerivAt_id' (0:ℂ)).mul h.differentiableAt.hasDerivAt).congr_of_eventuallyEq v)
  simp only [one_mul,zero_mul,add_zero] at j
  have gc := (analytic_curve a b c s.reg).continuousAt
  have b₀ : curve a b c (x 0)=1 := by simp [s.x0,curve]
  have n : curve a b c (x 0) ≠ 0 := by rw [b₀];exact one_ne_zero
  let y := fun t ↦ g t^2 / curve a b c (x t)
  have l : ContinuousAt y 0 := (h.continuousAt.pow 2).div gc n
  have z : ‖y 0‖ < 2 := by simp [y,b₀,← j]
  filter_upwards [l.norm.eventually (gt_mem_nhds z),s.near,v,gc.eventually_ne n] with t k f r p
  have m : x t= y t*t^2 := by
    have u := f.energy
    rw [r,rhs] at u
    unfold y
    field_simp
    linear_combination -u
  rw [m,norm_mul,norm_pow]
  exact mul_le_mul_of_nonneg_right (le_of_lt k) (sq_nonneg _)

theorem warm_seed (s : Seed a b c x w) : ∀ᶠ t in 𝓝 (0:ℂ), Mark (x t) 1 (‖t‖^2) := by
  have j : ∀ᶠ t in 𝓝 (0:ℂ), ‖t‖^2 < 1/64 :=
    (continuousAt_id.norm.pow 2).eventually (gt_mem_nhds (by norm_num))
  filter_upwards [small_seed s,j] with t k r
  constructor
  · intro _
    rw [norm_one]
    unfold smallP smallQ
    exact ⟨by linarith only [k,show 0 ≤ ‖t‖^4 by positivity],
      by linarith only [show 0 ≤ ‖t‖^4 by positivity]⟩
  intro v
  exact (v.not_ge r.le).elim

end
end A366724.Stem
#print axioms A366724.Stem.small_seed
#print axioms A366724.Stem.warm_seed
