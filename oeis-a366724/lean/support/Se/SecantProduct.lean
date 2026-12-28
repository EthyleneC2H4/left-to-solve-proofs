import SecantBase
namespace A366724.Secant
open A366724.Moving A366724.Contact
variable {a m d n : ℕ}

def jval (a m d : ℕ) := J a ((m:ℤ)+d) (m+d+m)
def kval (a m d : ℕ) := K a ((m:ℤ)+d) (m+d+m)
def Z (a m d : ℕ) := Int.gcd (jval a m d) (kval a m d)
def gap (a m d : ℕ) := (P (a+(m+d))-P a).natAbs
def total (a m d : ℕ) := gap a m d / 24

theorem cover (a m d : ℕ) :
    (Z a m d:ℤ) ∣ jval a m d ∧ (Z a m d:ℤ) ∣ kval a m d :=
  ⟨Int.gcd_dvd_left _ _,Int.gcd_dvd_right _ _⟩

namespace Solution
variable (p : Hit a m d)
include p

theorem curve : Point a ((m:ℤ)+d) (m+d+m) := by
  have g := translate (h:=m+d) (l:=m) (a:=a) (by linarith only [p.eq])
  push_cast at g
  exact g

theorem core : (d:ℤ)*kval a m d=(2*(m:ℤ)^2-(d:ℤ)^2)*jval a m d :=
  identity (curve p)

theorem reduced : (V m d:ℤ)*kval a m d =
    (2*(m:ℤ)*U m d-(d:ℤ)*V m d)*jval a m d := by
  obtain ⟨l,r,_⟩ := decomp m d
  have u : (common m d:ℤ)*U m d=m := by exact_mod_cast l
  have v : (common m d:ℤ)*V m d=d := by exact_mod_cast r
  apply mul_left_cancel₀ (Int.natCast_ne_zero.mpr p.cp.ne')
  linear_combination core p + (kval a m d+(d:ℤ)*jval a m d)*v - 2*(m:ℤ)*jval a m d*u

theorem big : 3*(a+(m+d))^2 < jval a m d := by
  have y := size (a:=(a:ℤ)) (h:=(m:ℤ)+d) (m:=(m:ℤ)) (by exact_mod_cast p.ha)
    (by exact_mod_cast p.hh) (by exact_mod_cast p.hl)
  unfold jval
  exact_mod_cast y

theorem divides : jval a m d ∣ (V m d:ℤ)*Z a m d := by
  rw [Z,Int.gcd_eq_gcd_ab,mul_add,← mul_assoc,← mul_assoc (V m d:ℤ) (kval a m d),reduced p]
  exact dvd_add (dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
    (dvd_mul_of_dvd_left (dvd_mul_left _ _) _)

theorem large : 3*(a+(m+d))*common m d < Z a m d := by
  have g := big p
  have jp : 0 < jval a m d := by linarith only [g,sq_nonneg ((a:ℤ)+(m+d:ℤ))]
  have vp : 0 < V m d := by
    have eq := (decomp m d).2.1
    have s := p.positive
    exact Nat.pos_of_ne_zero (by intro z;rw [z,mul_zero] at eq;omega)
  have zp : 0 < Z a m d := Int.gcd_pos_of_ne_zero_left _ jp.ne'
  have u := Int.natAbs_dvd_natAbs.mpr (divides p)
  rw [Int.natAbs_mul,Int.natAbs_natCast,Int.natAbs_natCast] at u
  have r := Nat.le_of_dvd (Nat.mul_pos vp zp) u
  have t : 3*(a+(m+d))^2 < (jval a m d).natAbs := by
    apply Int.ofNat_lt.mp
    rw [Int.natCast_natAbs,abs_of_pos jp]
    exact_mod_cast g
  have h := Nat.mul_lt_mul_of_pos_right (t.trans_le r) p.cp
  have l := (decomp m d).2.1
  apply Nat.lt_of_mul_lt_mul_left
  have k := Nat.mul_le_mul_right (Z a m d) (show d ≤ a+(m+d) by omega)
  rw [mul_comm (V m d*Z a m d) (common m d),← mul_assoc (common m d),l] at h
  exact (show (a+(m+d))*(3*(a+(m+d))*common m d) < (a+(m+d))*Z a m d by
    linarith only [h,k])

end Solution
end A366724.Secant
#print axioms A366724.Secant.Solution.large
