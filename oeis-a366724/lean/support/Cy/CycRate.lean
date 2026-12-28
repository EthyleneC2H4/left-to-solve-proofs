import R2Now

/-! The normalized lengths of the last i stages are monotone in K. -/
namespace A366724.Rotation
open Quartic Local

def piece (x i : ℤ) := (x-i)^3 - 7*(x-i)+24

theorem piece_rises {x y i : ℤ} (h : 600 ≤ x) (ht : x ≤ y) (l : 0 ≤ i) (it : 2*i ≤ x) :
    piece x i*y^3 ≤ piece y i*x^3 := by
  have hx : 0 < x := by omega
  have hy : 0 < y := by omega
  have le : x*(y-i) ≥ y*(x-i) := by linarith only [mul_nonneg (sub_nonneg.mpr ht) l]
  have t := pow_le_pow_left₀ (mul_nonneg (by omega : 0 ≤ y) (by omega : 0 ≤ x-i)) le 3
  have v : 2*x*(x^2+x*y+y^2) ≤ 3*x*y*(x+y) := by
    have z := mul_nonneg (sub_nonneg.mpr ht) (show 0 ≤ x*(2*x+y) by positivity)
    linarith only [z]
  have q : 7*i+24 ≤ 4*x := by omega
  have w := mul_le_mul_of_nonneg_right q (by positivity : 0 ≤ x^2+x*y+y^2)
  have p : (7*i+24)*(x^2+x*y+y^2) ≤ 7*x*y*(x+y) := by
    linarith only [v,w,show 0 ≤ x*y*(x+y) by positivity]
  have r := mul_le_mul_of_nonneg_left p (sub_nonneg.mpr ht)
  unfold piece
  linarith only [t,r]

def length (K i j : ℕ) : ℤ := P (K-i)-P (K-j)

variable {A B i j : ℕ}

theorem more (hi : j < A) :
    length A i (j+1) = length A i j + 4*piece A j := by
  unfold length P piece
  rw [Nat.cast_sub (by omega : j+1 ≤ A),Nat.cast_sub hi.le]
  push_cast
  ring

theorem ratio (ha : 600 ≤ A) (ab : A ≤ B) (ij : i ≤ j) (small : 2*j ≤ A) :
    length A i j*(B:ℤ)^3 ≤ length B i j*(A:ℤ)^3 := by
  induction j,ij using Nat.le_induction with
  | base => simp [length]
  | succ j l ih =>
    specialize ih (by omega)
    rw [more (by omega : j < A),more (by omega : j < B)]
    have g := piece_rises (by omega : (600:ℤ) ≤ A)
      (by omega : (A:ℤ) ≤ B) (Int.natCast_nonneg j) (by omega)
    linarith only [g,ih]

theorem positive (A : ℕ) (h : i ≤ j) : 0 ≤ length A i j :=
  sub_nonneg.mpr (p_strict.monotone (by omega))

theorem exact_time (h : 600 ≤ A) (i0 : 2*i ≤ A) (j0 : 2*j ≤ A) :
    length A i j=24*((start (A-i):ℤ)-start (A-j)) := by
  rw [length,start_agree (by omega),start_agree (by omega)]
  ring

end A366724.Rotation
#print axioms A366724.Rotation.ratio
#print axioms A366724.Rotation.exact_time
