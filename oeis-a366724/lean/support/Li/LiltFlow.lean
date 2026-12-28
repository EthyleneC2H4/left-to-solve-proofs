import LiltStart

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

structure Point (a b c : ℂ) (x w : ℂ → ℂ) (z : ℂ) : Prop where
  fst : HasDerivAt x (2*w z) z
  snd : HasDerivAt w (slope a b c (x z)) z
  energy : w z^2=rhs a b c (x z)

structure Flow (a b c : ℂ) (x w : ℂ → ℂ) (z : ℂ) : Prop where
  near : ∀ᶠ t in 𝓝 z, Point a b c x w t

variable {a b c z : ℂ} {x w : ℂ → ℂ}

theorem Flow.here (s : Flow a b c x w z) : Point a b c x w z := s.near.self_of_nhds
theorem Flow.reg (s : Flow a b c x w z) : AnalyticAt ℂ x z :=
  Complex.analyticAt_iff_eventually_differentiableAt.mpr
    (s.near.mono fun _ t ↦ t.fst.differentiableAt)
theorem Flow.vel (s : Flow a b c x w z) : AnalyticAt ℂ w z :=
  Complex.analyticAt_iff_eventually_differentiableAt.mpr
    (s.near.mono fun _ t ↦ t.snd.differentiableAt)

theorem lift_energy (x₁ : AnalyticAt ℂ x z) (w₁ : AnalyticAt ℂ w z)
    (u : ∀ᶠ t in 𝓝 z, HasDerivAt x (2*w t) t)
    (e : ∀ᶠ t in 𝓝 z, w t^2=rhs a b c (x t)) (h : ∃ᶠ t in 𝓝 z, w t ≠ 0) :
    Flow a b c x w z := by
  have y : AnalyticAt ℂ (fun t ↦ slope a b c (x t)) z := by
    unfold slope
    exact ((analyticAt_const.add (analyticAt_const.mul x₁)).add
      (analyticAt_const.mul (x₁.pow 2))).add (analyticAt_const.mul (x₁.pow 3))
  have p : deriv w =ᶠ[𝓝 z] (fun t ↦ slope a b c (x t)) := by
    rcases w₁.deriv.eventually_eq_or_eventually_ne y with r|r
    · exact r
    exfalso
    have local_slope (t : ℂ) (h₁ : HasDerivAt x (2*w t) t)
        (h₂ : ∀ᶠ s in 𝓝 t, w s^2=rhs a b c (x s)) (k : AnalyticAt ℂ w t)
        (n : w t ≠ 0) : deriv w t=slope a b c (x t) := by
      have eq : (fun s ↦ w s^2) =ᶠ[𝓝 t] (fun s ↦ rhs a b c (x s)) := h₂
      have q := ((k.differentiableAt.hasDerivAt.pow 2).congr_of_eventuallyEq
        eq.symm).unique (rhs_deriv a b c h₁)
      apply mul_left_cancel₀ n
      norm_num at q
      linear_combination q/2
    have vanish : ∀ᶠ t in 𝓝[≠] z, w t=0 := by
      filter_upwards [r,u.filter_mono nhdsWithin_le_nhds,
        e.eventually_nhds.filter_mono nhdsWithin_le_nhds,
        w₁.eventually_analyticAt.filter_mono nhdsWithin_le_nhds] with t v i j k
      exact by_contra fun n ↦ v (local_slope t i j k n)
    have l := w₁.frequently_zero_iff_eventually_zero.mp vanish.frequently
    exact h (l.mono fun _ t ↦ not_ne_iff.mpr t)
  refine ⟨?_⟩
  filter_upwards [u,w₁.eventually_analyticAt,e,p] with t l f q v
  exact ⟨l,f.differentiableAt.hasDerivAt.congr_deriv v,q⟩

end
end A366724.Lilt
#print axioms A366724.Lilt.Flow.reg
#print axioms A366724.Lilt.Flow.vel
#print axioms A366724.Lilt.lift_energy
