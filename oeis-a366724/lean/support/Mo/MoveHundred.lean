import MoveBatches

namespace A366724.Moving
variable {a h l t k m : ℕ}

namespace Actual
variable (e : Actual a h l)
include e

theorem first100 (cap : a ≤ 100) : (2*a+1)^2 ≤ 2*(a+h)+1 := by
  by_contra! bad
  have t := Nat.pow_le_pow_left (show 2*a+1 ≤ 201 by omega) 2
  norm_num at t
  have hh := e.hh
  have hl := e.hl
  exact Short.block100 (b:=a+h) (c:=a+h+l) e.ha cap (by omega) (by omega) (by omega) e.eq

theorem large_gcd (cap : a ≤ 100) : 10^324 < h.gcd l := by
  by_contra! small
  exact (e.primitive (e.first100 cap)).not_ge
    ((Nat.mul_le_mul (Nat.pow_le_pow_left cap 17) (Nat.pow_le_pow_left small 7)).trans
      (by decide +kernel))

theorem heavy (cap : a ≤ 100) (mp : 1 ≤ m) (one : Lump l m ∨ Lump h m ∨ Lump (h+l) m) :
    10^315 < m := by
  by_contra! small
  exact (e.edges (e.first100 cap) mp one).not_ge
    ((Nat.mul_le_mul (Nat.pow_le_pow_left cap 38) (Nat.pow_le_pow_left small 7)).trans
      (by decide +kernel))

theorem all_heavy (cap : a ≤ 100) (t0 : 1 ≤ t) (t1 : t ≤ 2)
    (mp : 1 ≤ m) (one : Lump (t*l+k*(h-l)) m) : 10^315 < m := by
  by_contra! small
  exact (e.lane (e.first100 cap) t0 t1 mp one).not_ge
    ((Nat.mul_le_mul (Nat.pow_le_pow_left cap 38) (Nat.pow_le_pow_left small 7)).trans
      (by decide +kernel))

end Actual

theorem first_hundred {a b c : ℕ} (ha : 1 ≤ a) (ab : a < b) (bc : b < c) (cap : a ≤ 100)
    (eq : P a + P c = 2*P b) :
    (10:ℤ)^2320 < 2*(b:ℤ)+1 ∧ 10^324 < (b-a).gcd (c-b) ∧
    (∀ m : ℕ, 1 ≤ m → (Lump (b-a) m ∨ Lump (c-b) m ∨ Lump (c-a) m) → 10^315 < m) ∧
    ∀ t k m : ℕ, 1 ≤ t → t ≤ 2 → 1 ≤ m →
      Lump (t*(c-b)+k*((b-a)-(c-b))) m → 10^315 < m := by
  have e : Actual a (b-a) (c-b) :=
    ⟨ha,by omega,by omega,by rwa [Nat.add_sub_of_le ab.le,Nat.add_sub_of_le bc.le]⟩
  have t := (e.tall (e.first100 cap)).2
  rw [Nat.add_sub_of_le ab.le] at t
  refine ⟨t,e.large_gcd cap,?_,fun _ _ _ t0 t1 mp one ↦ e.all_heavy cap t0 t1 mp one⟩
  intro m mp v
  apply e.heavy cap mp
  rw [show b-a+(c-b)=c-a by omega]
  rcases v with z|z|z
  · exact Or.inr (Or.inl z)
  · exact Or.inl z
  · exact Or.inr (Or.inr z)

end A366724.Moving
#check @A366724.Moving.first_hundred
#print axioms A366724.Moving.first_hundred
