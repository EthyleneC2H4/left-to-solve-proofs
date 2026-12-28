import SpanSeek
namespace A366724.Beam
open Finset Series

def value (d e : ℕ) : ℕ → Poly → ℤ
  | _,[] => 0
  | k,v::q => coefficient d k v*e^k+value d e (k+1) q

variable {n s k d : ℕ} {p : Poly}

theorem columns (v : n ≤ 32768) (a : s ≤ 1) (q : k+p.length ≤ 8) :
    packed n s d k p=∑ i ∈ range n, (B:ℤ)^i*value d (2*i+s) k p := by
  induction p generalizing k with
  | nil => simp [packed,value]
  | cons c l ih =>
    rw [List.length_cons] at q
    rw [packed,band_eq v a (by omega),ih (k:=k+1) (by omega),stack]
    simp only [value,mul_add,sum_add_distrib,Nat.cast_sum,Nat.cast_mul,Nat.cast_pow,mul_sum]
    congr 1
    apply sum_congr rfl
    intro i _
    ring

theorem assembled (v : n ≤ 32768) (a : s ≤ 1) (q : k+p.length ≤ 8)
    (y : ∀ i < n, 0 ≤ value d (2*i+s) k p) :
    (packed n s d k p).toNat=stack n (fun i ↦ (value d (2*i+s) k p).toNat) := by
  have m : packed n s d k p=(stack n (fun i ↦ (value d (2*i+s) k p).toNat):ℤ) := by
    rw [columns v a q,stack]
    simp only [Nat.cast_sum,Nat.cast_mul,Nat.cast_pow]
    apply sum_congr rfl
    intro i h
    rw [Int.toNat_of_nonneg (y i (mem_range.mp h))]
  rw [m,Int.toNat_natCast]

end A366724.Beam
#print axioms A366724.Beam.assembled
