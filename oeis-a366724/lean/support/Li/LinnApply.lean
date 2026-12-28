import LinnMerge

namespace A366724.Linn
open Finset 
noncomputable section

open Dell
variable {v j i r s n m w : ℕ} {a b c d : ℤ}
variable {X Y : ℤ} {U V : Piece}

structure Bound (v : ℕ) (U : Piece) (X : ℤ) : Prop where
  slot : Slot v U.a U.b
  mem : U ∈ items v
  hi : U.a ≤ maxA v
  shift : |U.b| ≤ 4*((v:ℤ)+1)*U.a
  low : 24*X ≤ U.a*X+U.b
  high : U.a*X+U.b ≤ 24*((v:ℤ)+1)^2*X

theorem is_close (p : 0<a) (q : 0<c)
    (w : (start v:ℤ)* |(r:ℤ)^3*a^2-(s:ℤ)^3*c^2| ≤
      fee3 v*max ((r:ℤ)^3*a^2) ((s:ℤ)^3*c^2)) :
    close v ⟨s,a,b⟩ ⟨r,c,d⟩ := by
  simp only [close,Key.den,Key.num,if_neg p.ne',if_neg q.ne']
  rw [abs_sub_comm,max_comm]
  exact w

theorem forbidden (ok : Approved v) (u : Bound v U X) (w : Bound v V Y)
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
  have es : eligible v s=true := keep g v₂ w.hi q
  have er : eligible v r=true := by
    rw [abs_sub_comm,max_comm] at q
    unfold lead at g
    exact keep (by omega) v₁ u.hi q
  obtain ⟨data,good,checked⟩ := ok
  exact blocked (via checked good u.mem w.mem h₁ h₂ c d es er)
    (is_close v₁ v₂ q) t h g (goes l₀ k g f e)

end
end A366724.Linn
#print axioms A366724.Linn.is_close
#print axioms A366724.Linn.forbidden
