import ArborSend
import OrchidBound

namespace A366724.Arbor
open Polynomial
noncomputable section

open Filter
open scoped Topology

structure Arc (W : WeierstrassCurve ℚ) (h : ℕ → ℂ → ℂ) : Prop where
  zero : ∀ᶠ z in 𝓝 0, h 0 z=0
  regular : AnalyticAt ℂ (h 1) 0
  start : h 1 0=0
  order : analyticOrderAt (h 1) 0=2
  plus : ∀ n, ∀ᶠ z in 𝓝 0, Next (W.map (algebraMap ℚ ℂ))
    (h (n+1) z) (h 1 z) (h (n+2) z) (h n z)

variable {W : WeierstrassCurve ℚ} {h : ℕ → ℂ → ℂ}

theorem Arc.free (s : Arc W h) : Transcendental ℚ (send (h 1)) := by
  rintro ⟨p,n,t⟩
  rw [send_single] at t
  have l := Orchid.mono_order n s.regular s.start s.order
  have v := (Orchid.ae_analytic p s.regular).eventually_eq_zero_or_eventually_ne_zero
  rcases v with v|v
  · rw [analyticOrderAt_eq_top.mpr v] at l
    exact (ENat.natCast_ne_top _) (top_unique l)
  exact away v t

theorem Arc.tight [W.IsElliptic] (s : Arc W h)
    {a b : ℕ} (co : a.Coprime b) (ap : 0 < a) (bp : 0 < b)
    {q : P[X]} (n : q ≠ 0) (z : ∀ᶠ t in 𝓝 0, Orchid.line q (h b) (h a) t=0) :
    a^2 ≤ Orchid.dx q ∧ b^2 ≤ Orchid.dy q := by
  apply needed W (fun i ↦ send (h i)) _ s.free _ co ap bp n
  · rw [send_double]
    exact atZero z
  · exact atZero s.zero
  intro n
  exact send_step W (s.plus n)

theorem Arc.no_flat [W.IsElliptic] (s : Arc W h)
    {a b : ℕ} (co : a.Coprime b) (ap : 0 < a) (bp : 0 < b)
    {f g l r : Orchid.Poly} {u v : ℂ → ℂ}
    (start : Orchid.Start f g l r (h b) (h a) u v) {d e : ℕ}
    (dp : 0 < d) (ep : 0 < e) (sk : d < a^2 ∨ e < b^2)
    {q : P[X]} (x : Orchid.dx q ≤ d) (y : Orchid.dy q ≤ e)
    (jets : ∀ i ≤ 17*d*e, iteratedDeriv i (Orchid.line q (h b) (h a)) 0=0) :
    q=0 := by
  by_contra n
  have z := s.tight co ap bp n (Orchid.multiplicity start dp ep x y jets)
  omega

end
end A366724.Arbor
#print axioms A366724.Arbor.Arc.free
#print axioms A366724.Arbor.Arc.tight
#print axioms A366724.Arbor.Arc.no_flat
