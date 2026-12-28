import LiltPoly

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

variable {a b c : ℚ} {x w : ℂ → ℂ}

def fast (w : ℂ → ℂ) (n : ℕ) (t : ℂ) := 2*(n:ℂ)*w (n*t)

theorem sample_reg (h : AnalyticAt ℂ x 0) (n : ℕ) : AnalyticAt ℂ (samples x n) 0 := by
  have r : AnalyticAt ℂ x (n*(0:ℂ)) := by rwa [mul_zero]
  exact AnalyticAt.comp (f:=fun t : ℂ ↦ n*t) (x:=(0:ℂ)) r
    (analyticAt_const.mul analyticAt_id)

theorem sample_rate (p : Seed a b c x w) {n : ℕ} (v : 0 < n) :
    analyticOrderAt (samples x n) 0=2 := by
  have g : AnalyticAt ℂ (fun t : ℂ ↦ n*t) 0 := analyticAt_const.mul analyticAt_id
  have l : deriv (fun t : ℂ ↦ n*t) 0 ≠ 0 := by
    rw [((hasDerivAt_id' (0:ℂ)).const_mul (n:ℂ)).deriv]
    simpa using (show (n:ℂ) ≠ 0 by exact_mod_cast v.ne')
  have e := analyticOrderAt_comp_of_deriv_ne_zero (f:=x) g l
  rw [mul_zero,p.order] at e
  exact e

theorem scaled (p : Seed a b c x w) (n : ℕ) :
    ∀ᶠ z in 𝓝 (0:ℂ), HasDerivAt (samples x n) (fast w n z) z ∧
      HasDerivAt (fast w n) (Polynomial.aeval (samples x n z) (secondPoly a b c n)) z ∧
      Polynomial.aeval (samples x n z) (firstPoly a b c n)=(fast w n z)^2 := by
  filter_upwards [(motions n).eventually p.near] with z t
  have h := (hasDerivAt_id' z).const_mul (n:ℂ)
  rw [first_apply,second_apply]
  refine ⟨(t.fst.comp z h).congr_deriv ?_,
    ((t.snd.comp z h).const_mul (2*(n:ℂ))).congr_deriv ?_,?_⟩
  · unfold fast
    ring
  · unfold samples
    ring
  unfold fast samples
  rw [← t.energy]
  ring

end
end A366724.Lilt
#print axioms A366724.Lilt.sample_rate
#print axioms A366724.Lilt.scaled
