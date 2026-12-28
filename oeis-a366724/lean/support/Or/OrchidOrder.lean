import OrchidFlat
import OrchidBidegree

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section

open Filter
open scoped Topology
variable {x y u v : ℂ → ℂ} {p f g l r : Poly}

theorem mono_order {p : Polynomial ℚ} (n : p ≠ 0) (hx : AnalyticAt ℂ x 0)
    (xz : x 0=0) (xo : analyticOrderAt x 0=2) :
    analyticOrderAt (fun z ↦ aeval (x z) p) 0 ≤ ((2*p.natDegree:ℕ):ℕ∞) := by
  obtain ⟨q,e,h⟩ := p.exists_eq_pow_rootMultiplicity_mul_and_not_dvd n 0
  have b : rootMultiplicity 0 p ≤ p.natDegree := by
    have k := natDegree_le_of_dvd (pow_rootMultiplicity_dvd p 0) n
    simpa using k
  have k : (aeval (x 0)) q ≠ 0 := by
    have h' : q.eval 0 ≠ 0 := fun z ↦ h (dvd_iff_isRoot.mpr z)
    rw [xz, ← map_zero (algebraMap ℚ ℂ),aeval_algebraMap_apply,coe_aeval_eq_eval]
    exact (algebraMap ℚ ℂ).injective.ne h'
  have v₀ : analyticOrderAt (fun z ↦ aeval (x z) q) 0=0 :=
    analyticOrderAt_eq_zero.mpr (Or.inr k)
  have v₁ : (fun z ↦ aeval (x z) p) = x^(rootMultiplicity 0 p)*
      (fun z ↦ aeval (x z) q) := by
    ext1 z
    conv_lhs => rw [e]
    simp
  rw [v₁,analyticOrderAt_mul (hx.pow _) (ae_analytic q hx),v₀,add_zero,
    analyticOrderAt_pow hx,xo,nsmul_eq_mul,mul_comm,← Nat.cast_ofNat (n:=2),
    ← ENat.natCast_mul,ENat.natCast_le_natCast]
  exact Nat.mul_le_mul_left _ b

theorem flow_order (s : Orbit f g l r x y u v) (p : Poly) :
    analyticOrderAt (deriv (line p x y)) 0 ≤ analyticOrderAt (line (cross p f g) x y) 0 := by
  let t := line (px p) x y*u-line (py p) x y*v
  have a : AnalyticAt ℂ t 0 :=
    ((regular _ s.mx s.my).mul s.mu).sub ((regular _ s.mx s.my).mul s.mv)
  have e : line (cross p f g) x y =ᶠ[𝓝 0] deriv (line p x y)*t :=
    s.localEq.mono fun _ k ↦ k.factor p
  rw [analyticOrderAt_congr e,analyticOrderAt_mul (regular _ s.mx s.my).deriv a]
  exact le_self_add

theorem sum_order (s : Orbit f g l r x y u v) {t : Polynomial ℚ} {a b : Poly}
    (e : C t=p*a+cross p f g*b) (z : line p x y 0=0) :
    analyticOrderAt (deriv (line p x y)) 0 ≤
      analyticOrderAt (fun z ↦ aeval (x z) t) 0 := by
  rw [← line_C t x y,e,line_add,line_mul,line_mul]
  apply le_trans _ le_analyticOrderAt_add
  rw [analyticOrderAt_mul (regular _ s.mx s.my) (regular _ s.mx s.my),
    analyticOrderAt_mul (regular _ s.mx s.my) (regular _ s.mx s.my)]
  have h := (regular p s.mx s.my).analyticOrderAt_deriv_add_one
  simp only [z,sub_zero] at h
  exact le_min ((le_self_add.trans_eq h).trans le_self_add)
    ((flow_order s p).trans le_self_add)

end
end A366724.Orchid
#print axioms A366724.Orchid.mono_order
#print axioms A366724.Orchid.flow_order
#print axioms A366724.Orchid.sum_order
