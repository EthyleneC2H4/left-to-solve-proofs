import RindCode

namespace A366724.Seam
open Lilt
noncomputable section

open Rind
def Raw (z : Rind.Basis) (d : ℂ) (K : ℝ) (x : ℂ) := Stamp z (d*x) K

structure Signed (z : Rind.Basis) (q : ℂ) (H : ℝ) (x w : ℂ) : Prop where
  bound : 1 ≤ H
  nz : q ≠ 0
  one : Raw z q H 1
  num : Raw z q H x
  vel : Raw z (q^2) (H^2) w

def Height (z : Rind.Basis) (H : ℝ) (x w : ℂ) := ∃ q, Signed z q H x w

namespace Raw
variable {z : Rind.Basis} {p q x y : ℂ} {H K : ℝ}

theorem fit (a : Raw z p H x) (e : p=q) (s : H ≤ K) : Raw z q K x :=
  e ▸ Stamp.mono a s

theorem widen (a : Raw z p H x) (s : H ≤ K) : Raw z p K x := Stamp.mono a s

theorem add (a : Raw z p H x) (b : Raw z p K y) : Raw z p (H+K) (x+y) := by
  rw [Raw,mul_add]
  exact Stamp.plus a b

theorem sub (a : Raw z p H x) (b : Raw z p K y) : Raw z p (H+K) (x-y) := by
  rw [Raw,mul_sub]
  exact Stamp.diff a b

theorem mul (a : Raw z p H x) (b : Raw z q K y) : Raw z (p*q) (H*K) (x*y) := by
  rw [Raw,mul_mul_mul_comm]
  exact Stamp.times a b

theorem lift (a : Raw z p H x) (b : Raw z q K 1) : Raw z (p*q) (H*K) x := by
  simpa only [mul_one] using a.mul b

theorem pow (a : Raw z p H x) (n : ℕ) : Raw z (p^n) (H^n) (x^n) := by
  rw [Raw,← mul_pow]
  exact Stamp.power a n

theorem scalar (a : Raw z p H x) (n : ℕ) : Raw z p ((n:ℝ)*H) (n*x) := by
  rw [Raw,mul_left_comm]
  exact Stamp.times_nat a n

theorem twice (a : Raw z p H x) : Raw z p (2*H) (2*x) := by
  simpa using a.scalar 2

theorem triple (a : Raw z p H x) : Raw z p (3*H) (3*x) := by
  simpa using a.scalar 3

theorem four (a : Raw z p H x) : Raw z p (4*H) (4*x) := by
  simpa using a.scalar 4

theorem neg (a : Raw z p H x) : Raw z p H (-x) := by
  have k : Raw z p 0 0 := by rw [Raw,mul_zero];exact stamp_zero _
  simpa only [zero_add,zero_sub] using k.sub a

theorem clear (a : Stamp z x H) : Raw z 1 H x := by rwa [Raw,one_mul]
end Raw

variable {z : Rind.Basis} {p q x y u w : ℂ} {H K : ℝ}

theorem Signed.one2 (a : Signed z p H x w) : Raw z (p^2) (H^2) 1 := by
  simpa only [one_pow] using a.one.pow 2

theorem Signed.linear (a : Signed z p H x w) : Raw z (p^2) (H^2) x := by
  simpa only [sq] using a.num.lift a.one

theorem Signed.raise (a : Signed z p H x w) (k : H ≤ K) : Signed z p K x w :=
  ⟨a.bound.trans k,a.nz,a.one.widen k,a.num.widen k,
    a.vel.widen (pow_le_pow_left₀ (zero_le_one.trans a.bound) k 2)⟩

theorem tiny (z : Rind.Basis) : Height z 1 0 0 :=
  ⟨1,le_rfl,one_ne_zero,by rw [Raw,mul_one];exact stamp_one _,
    by rw [Raw,mul_zero];exact (stamp_zero _).mono zero_le_one,
    by rw [Raw,mul_zero,one_pow];exact (stamp_zero _).mono zero_le_one⟩

end
end A366724.Seam
#print axioms A366724.Seam.Raw.fit
#print axioms A366724.Seam.Raw.mul
#print axioms A366724.Seam.Signed.linear
#print axioms A366724.Seam.tiny

