import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Complex.SqrtDeriv
import Mathlib.Analysis.Analytic.Order
import Mathlib.Analysis.Complex.RealDeriv
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Calculus.Deriv.Star

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

theorem primitive {g : ℂ → ℂ} (m : AnalyticAt ℂ g 0) (h : g 0=1) :
    ∃ F : ℂ → ℂ, F 0=0 ∧ AnalyticAt ℂ F 0 ∧
      ∀ᶠ t in 𝓝 (0:ℂ), HasDerivAt F (g t)⁻¹ t ∧ g t ≠ 0 := by
  have n : g 0 ≠ 0 := by rw [h];exact one_ne_zero
  have l := (m.inv n).eventually_analyticAt
  obtain ⟨d,p,e⟩ := Metric.mem_nhds_iff.mp l
  have w : DifferentiableOn ℂ (fun t ↦ (g t)⁻¹) (Metric.ball 0 d) :=
    fun z u ↦ (e u).differentiableAt.differentiableWithinAt
  obtain ⟨F,q,b⟩ := w.isExactOn_ball.with_val_at 0 0
  have r := Metric.ball_mem_nhds (0:ℂ) p
  have v : ∀ᶠ z in 𝓝 (0:ℂ), HasDerivAt F (g z)⁻¹ z :=
    (eventually_mem_set.mpr r).mono b
  exact ⟨F,q,Complex.analyticAt_iff_eventually_differentiableAt.mpr
    (v.mono fun _ a ↦ a.differentiableAt),v.and (m.continuousAt.eventually_ne n)⟩

theorem local_solution {g : ℂ → ℂ} (m : AnalyticAt ℂ g 0) (h : g 0=1) :
    ∃ y : ℂ → ℂ, y 0=0 ∧ AnalyticAt ℂ y 0 ∧
      ∀ᶠ z in 𝓝 (0:ℂ), HasDerivAt y (g (y z)) z := by
  obtain ⟨F,p,a,w⟩ := primitive m h
  have n : deriv F 0 ≠ 0 := by rw [w.self_of_nhds.1.deriv,h,inv_one];exact one_ne_zero
  let y := a.hasStrictDerivAt.localInverse _ _ _ n
  have y₀ : y 0=0 := by
    have t : y (F 0)=0 := (a.hasStrictDerivAt.eventually_left_inverse n).self_of_nhds
    rwa [p] at t
  have hy : AnalyticAt ℂ y 0 := p ▸ a.analyticAt_localInverse n
  have q : ∀ᶠ z in 𝓝 (0:ℂ), F (y z)=z := p ▸ a.hasStrictDerivAt.eventually_right_inverse n
  have z : Tendsto y (𝓝 0) (𝓝 0) := by simpa [y₀] using hy.continuousAt.tendsto
  refine ⟨y,y₀,hy,?_⟩
  filter_upwards [z.eventually w,q.eventually_nhds,hy.eventually_continuousAt] with s c b d
  simpa only [inv_inv] using HasDerivAt.of_local_left_inverse d c.1 (inv_ne_zero c.2) b

end
end A366724.Lilt
#print axioms A366724.Lilt.primitive
#print axioms A366724.Lilt.local_solution
