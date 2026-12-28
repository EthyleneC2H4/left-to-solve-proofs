import SprigStep
import ArborArc

namespace A366724.Quill
open Sprig Arbor Orchid Polynomial

theorem degree_free {A a X T : ℕ} (p : 0 < A) (s : T*A ≤ 8*a) (u : 64*X < T^2) :
    X*A^2 < a^2 := by
  have k := Nat.pow_le_pow_left s 2
  have b := Nat.mul_lt_mul_of_pos_right u (Nat.pow_pos p (n:=2))
  linarith only [b,k]

variable {ι : Type} {w u v : ι → ℤ} {a b A B M : ℤ} {T X : ℕ}

theorem margin (h : Two w M T u v a b A B) (z : 64*X < T^2) :
    X*B.toNat^2 < a.natAbs^2 ∨ X*A.toNat^2 < b.natAbs^2 := by
  have e := h.up
  have f := h.vp
  rcases h.long with t|t
  · left
    apply degree_free (by omega) _ z
    exact_mod_cast (show (T:ℤ)*B.toNat ≤ 8*(a.natAbs:ℤ) by
      rwa [Int.toNat_of_nonneg f.le,Int.natCast_natAbs])
  right
  apply degree_free (by omega) _ z
  exact_mod_cast (show (T:ℤ)*A.toNat ≤ 8*(b.natAbs:ℤ) by
    rwa [Int.toNat_of_nonneg e.le,Int.natCast_natAbs])

theorem nonzero (h : Two w M T u v a b A B) (z : 64*X < T^2) (xp : 0 < X)
    {W : WeierstrassCurve ℚ} [W.IsElliptic] {s : ℕ → ℂ → ℂ} (arc : Arc W s)
    {f g l r : Poly} {U V : ℂ → ℂ}
    (start : Start f g l r (s b.natAbs) (s a.natAbs) U V) {q : Poly}
    (n : q ≠ 0) (x : dx q ≤ X*B.toNat^2) (y : dy q ≤ X*A.toNat^2) :
    ∃ i ≤ 17*(X*B.toNat^2)*(X*A.toNat^2),
      iteratedDeriv i (line q (s b.natAbs) (s a.natAbs)) 0 ≠ 0 := by
  have e := h.up
  have f := h.vp
  have c : 0 < A.toNat := by omega
  have d : 0 < B.toNat := by omega
  by_contra! m
  exact n (arc.no_flat h.pr (Int.natAbs_pos.mpr h.an) (Int.natAbs_pos.mpr h.bn)
    start (by positivity) (by positivity) (margin h z) x y m)

end A366724.Quill
#check @A366724.Quill.nonzero
#print axioms A366724.Quill.margin
#print axioms A366724.Quill.nonzero
