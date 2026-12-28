import MomentBan
namespace A366724.Seven
variable {k i s t d b r a : ℤ}

def cost (k d r : ℤ) :=
  4*((3*k+2)*d+3*k*d^2-2*d^3)-24*d*r

def change (k b i : ℤ) :=
  b*i+(6*k^2+18*k-1)*i^2+(4*k+6)*i^3+i^4

def tailX (k d i s t : ℤ) :=
  k*(4*i^3*s+18*i^2*s-12*s^3-12*s^2)
    +d*(16*s^3-i^4-6*i^3-12*i*s^2)+24*t*s^2
    +(i^4*s+6*i^3*s-i^2*s-12*i*s^3-12*i*s^2+8*s^4-8*s^2)

theorem projected (hit : cost (k+i) (d+s) t=cost k d r+change k b i) :
    24*d^2*(t-r) =
      (-b*d+12*d^3+12*d^2)*i+(-6*d*k^2-18*d*k+d)*i^2
      +(-24*d^3+24*d^2*k+12*d*k-24*d*r+8*d)*s+(b+12*d^2)*(i*s)
      -4*d*k*(i^3+3*s^2)+6*k^2*(i^2*s)+tailX k d i s t := by
  unfold cost change at hit
  unfold tailX
  linear_combination (s-d)*hit

namespace I
variable {x y X Y : ℤ}

theorem plus (a : |x| ≤ X) (b : |y| ≤ Y) : |x+y| ≤ X+Y :=
  (abs_add_le _ _).trans (add_le_add a b)
theorem minus (a : |x| ≤ X) (b : |y| ≤ Y) : |x-y| ≤ X+Y :=
  (abs_sub _ _).trans (add_le_add a b)
theorem times (a : |x| ≤ X) (b : |y| ≤ Y) : |x*y| ≤ X*Y := by
  rw [abs_mul]
  exact mul_le_mul a b (abs_nonneg _) ((abs_nonneg _).trans a)
theorem scale (n : ℕ) (a : |x| ≤ X) : |(n:ℤ)*x| ≤ (n:ℤ)*X := by
  rw [abs_mul,abs_of_nonneg (Int.natCast_nonneg n)]
  exact mul_le_mul_of_nonneg_left a (Int.natCast_nonneg n)
theorem power (n : ℕ) (a : |x| ≤ X) : |x^n| ≤ X^n := by
  rw [abs_pow]
  exact pow_le_pow_left₀ (abs_nonneg _) a _
end I
open I

theorem tailBound (lg : 10^13 ≤ k) (dx : |d| ≤ k) (ix : |i| ≤ 3)
    (sx : |s| ≤ 50) (tx : |t| ≤ 2*k) : |tailX k d i s t| ≤ 10^7*k := by
  have i2 := power 2 ix
  have i3 := power 3 ix
  have i4 := power 4 ix
  have s2 := power 2 sx
  have s3 := power 3 sx
  have s4 := power 4 sx
  have B := minus (minus (plus (times (scale 4 i3) sx) (times (scale 18 i2) sx))
    (scale 12 s3)) (scale 12 s2)
  have C := minus (minus (minus (scale 16 s3) i4) (scale 6 i3)) (times (scale 12 ix) s2)
  have D := times (scale 24 tx) s2
  have E := minus (plus (minus (minus (minus (plus (times i4 sx) (times (scale 6 i3) sx))
    (times i2 sx)) (times (scale 12 ix) s3)) (times (scale 12 ix) s2)) (scale 8 s4)) (scale 8 s2)
  have h := plus (plus (plus (times (x:=k) (X:=k) (by rw [abs_of_nonneg (by omega)]) B)
    (times dx C)) D) E
  push_cast at h
  unfold tailX
  exact h.trans (by norm_num; linarith only [lg])
end A366724.Seven
#print axioms A366724.Seven.projected
#print axioms A366724.Seven.tailBound
