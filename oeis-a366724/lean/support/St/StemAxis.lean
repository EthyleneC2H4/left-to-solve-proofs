import StemGlue

namespace A366724.Stem
open Lilt
noncomputable section

open Filter
open scoped Topology
open scoped ComplexConjugate

def OnLine (p : ℂ → ℂ) := ∀ s : ℝ, AnalyticAt ℂ p (s:ℂ)

theorem continuation {p q : ℂ → ℂ} (h : OnLine p) (k : OnLine q)
    (e : p =ᶠ[𝓝 0] q) (s : ℝ) : p =ᶠ[𝓝 (s:ℂ)] q := by
  let B := Set.range (Complex.ofReal)
  have f : AnalyticOnNhd ℂ p B := by rintro _ ⟨t,rfl⟩;exact h t
  have g : AnalyticOnNhd ℂ q B := by rintro _ ⟨t,rfl⟩;exact k t
  have a := f.eqOn_of_preconnected_of_eventuallyEq g
    (isPreconnected_range Complex.continuous_ofReal) ⟨0,Complex.ofReal_zero⟩ e
  apply ((h s).frequently_eq_iff_eventually_eq (k s)).mp
  intro n
  have l : Tendsto Complex.ofReal (𝓝[≠] s) (𝓝[≠] (s:ℂ)) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
    · exact (Complex.continuous_ofReal.tendsto s).mono_left nhdsWithin_le_nhds
    exact (eventually_mem_nhdsWithin).mono fun _ r ↦ Complex.ofReal_injective.ne r
  obtain ⟨t,m⟩ := (l.eventually n).exists
  exact m (a ⟨t,rfl⟩)

theorem real_values {p : ℂ → ℂ} (h : OnLine p)
    (e : (fun t ↦ conj (p (conj t))) =ᶠ[𝓝 0] p) (s : ℝ) :
    conj (p (s:ℂ))=p (s:ℂ) := by
  have k : OnLine (fun t ↦ conj (p (conj t))) := by
    intro t
    apply Complex.analyticAt_iff_eventually_differentiableAt.mpr
    have u : Tendsto (fun z : ℂ ↦ conj z) (𝓝 (t:ℂ)) (𝓝 (t:ℂ)) := by
      simpa using Complex.continuous_conj.tendsto (t:ℂ)
    filter_upwards [u.eventually (h t).eventually_analyticAt] with z w
    have g := w.differentiableAt.hasDerivAt.conj_conj
    rw [starRingEnd_self_apply] at g
    exact g.differentiableAt
  simpa using (continuation k h e s).self_of_nhds

end
end A366724.Stem
#print axioms A366724.Stem.continuation
#print axioms A366724.Stem.real_values
