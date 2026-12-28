import RheaCore

namespace A366724.Rhea
open Finset 
noncomputable section

open Dell Linn
variable {v j i r s n m w : ℕ} {a b c d : ℤ}
variable {X Y : ℤ} {U V : Piece}
theorem excludes (ok : Done v) (bound : v ≤ 196) (u : Bound v U X) (w : Bound v V Y)
    (x : 0<X) (k : (start v:ℤ) ≤ (v+1:ℤ)*Y)
    (l : 0<s) (t : s<r) (h : r.Coprime s)
    (c : s ∣ U.mass) (d : r ∣ V.mass)
    (h₁ : U.mass≠0) (h₂ : V.mass≠0)
    (o : (s:ℤ)*Y ≤ r*X)
    (f : (r:ℤ)*(X^2-29)=s*(Y^2-29))
    (e : (r:ℤ)^2*(U.a*X+U.b)=(s:ℤ)^2*(V.a*Y+V.b)) : False := by
  have y : 116*((v:ℤ)+1)^2 < Y := by
    apply lt_of_mul_lt_mul_left _ (show (0:ℤ) ≤ v+1 by positivity)
    linarith only [start_enough v,k]
  have a : 0<Y := by linarith only [y,sq_nonneg ((v:ℤ)+1)]
  have p : IsCoprime (r:ℤ) (s:ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast,Int.natAbs_natCast]
    exact h
  have l₀ : (0:ℤ)<s := by omega
  have t₀ : (s:ℤ)<r := by omega
  have g := nonzero l₀ t₀ x a y u.slot w.slot p f
  have j := breadth l₀ t₀ a o e u.low w.high
  have v₁ := u.slot.positive
  have v₂ := w.slot.positive
  have q := main_ratio l₀ t₀ (by omega : (1:ℤ) ≤ v+1) j v₁ v₂ y k u.shift w.shift f e
  exact disjoint ok bound u w l t c d h₁ h₂ g (is_close v₁ v₂ q)

end
end A366724.Rhea
#print axioms A366724.Rhea.excludes

