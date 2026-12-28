import LiltFlow

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

theorem moving {w : ℂ → ℂ} {s d : ℂ} (h : HasDerivAt w d s) (n : d ≠ 0) :
    ∃ᶠ t in 𝓝 s, w t ≠ 0 := by
  intro k
  have e : w =ᶠ[𝓝 s] (fun _ ↦ 0) := k.mono fun _ v ↦ not_not.mp v
  exact n (h.unique ((hasDerivAt_const s (0:ℂ)).congr_of_eventuallyEq e))

structure Seed (a b c : ℂ) (x w : ℂ → ℂ) : Prop extends Flow a b c x w 0 where
  x0 : x 0=0
  w0 : w 0=0
  order : analyticOrderAt x 0=2

theorem origin (a b c : ℂ) : ∃ x w, Seed a b c x w := by
  obtain ⟨y,p,q,h,e⟩ := roots a b c
  let x := y^2
  let w := y*deriv y
  have r : AnalyticAt ℂ x 0 := q.pow _
  have k : AnalyticAt ℂ w 0 := q.mul q.deriv
  have d : HasDerivAt w 1 0 := by
    apply (q.differentiableAt.hasDerivAt.mul q.deriv.differentiableAt.hasDerivAt).congr_deriv
    rw [p,h]
    ring
  have f : ∀ᶠ z in 𝓝 (0:ℂ), HasDerivAt x (2*w z) z := by
    filter_upwards [q.eventually_analyticAt] with z g
    apply (g.differentiableAt.hasDerivAt.pow 2).congr_deriv
    simp [w,mul_assoc]
  have g : ∀ᶠ z in 𝓝 (0:ℂ), w z^2=rhs a b c (x z) := by
    filter_upwards [e] with z v
    simp only [w,x,Pi.mul_apply,Pi.pow_apply,mul_pow,v,rhs]
  refine ⟨x,w,lift_energy r k f g (moving d one_ne_zero),by simp [x,p],by simp [w,p],?_⟩
  have l := q.analyticOrderAt_eq_one_of_zero_deriv_ne_zero p (by rw [h];exact one_ne_zero)
  rw [show x=y^2 from rfl,analyticOrderAt_pow q,l]
  norm_num

theorem seed_slope {a b c : ℂ} {x w : ℂ → ℂ} (s : Seed a b c x w) :
    HasDerivAt w 1 0 := by
  simpa [s.x0,slope] using s.here.snd

end
end A366724.Lilt
#print axioms A366724.Lilt.moving
#print axioms A366724.Lilt.origin
#print axioms A366724.Lilt.seed_slope
