import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.IntervalCases
import Mathlib.NumberTheory.PythagoreanTriples
import Mathlib.Data.Nat.Factors
import Mathlib.RingTheory.Int.Basic
import Mathlib.RingTheory.Coprime.Lemmas
import QuadRoot
namespace A366724.Descent
variable {a b c d m n : ℤ}

theorem square (ap : 0 < a) (co : IsCoprime a b) (t : a*b=c^2) :
    ∃ x : ℤ, a=x^2 := by
  obtain ⟨x,e⟩ := Int.sq_of_gcd_eq_one (Int.isCoprime_iff_gcd_eq_one.mp co) t
  exact ⟨x,e.resolve_right (by nlinarith [sq_nonneg x])⟩

theorem outer (c : m.gcd n=1)
    (p : m%2=0 ∧ n%2=1 ∨ m%2=1 ∧ n%2=0) :
    IsCoprime (m+n) (m-n) := by
  let g := (m+n).gcd (m-n)
  have x : (g:ℤ) ∣ m+n := Int.gcd_dvd_left _ _
  have y : (g:ℤ) ∣ m-n := Int.gcd_dvd_right _ _
  have u : (g:ℤ) ∣ 2*m := by
    rw [show 2*m=m+n+(m-n) by ring]
    exact dvd_add x y
  have v : (g:ℤ) ∣ 2*n := by
    rw [show 2*n=m+n-(m-n) by ring]
    exact dvd_sub x y
  obtain ⟨i,j,e⟩ := Int.isCoprime_iff_gcd_eq_one.mpr c
  have w : (g:ℤ) ∣ 2 := by
    have h := dvd_add (dvd_mul_of_dvd_left u i) (dvd_mul_of_dvd_left v j)
    rwa [show 2*m*i+2*n*j=2 by linear_combination 2*e] at h
  apply Int.isCoprime_iff_gcd_eq_one.mpr
  change g=1
  rcases Nat.prime_two.eq_one_or_self_of_dvd g (Int.ofNat_dvd.mp w) with r|r
  · exact r
  rw [r] at x
  norm_num at x
  omega

theorem positive_root (p : 0 < a) (e : ∃ r : ℤ, a=r^2) :
    ∃ r : ℤ, 0 < r ∧ a=r^2 := by
  obtain ⟨r,z⟩ := e
  exact ⟨|r|,abs_pos.mpr (by intro h;rw [h] at z;norm_num at z;omega),by rwa [sq_abs]⟩

theorem split (mp : 0 < m) (np : 0 < n) (mn : n < m)
    (co : m.gcd n=1) (co' : (m^2-n^2).gcd (2*m*n)=1)
    (par : m%2=0 ∧ n%2=1 ∨ m%2=1 ∧ n%2=0)
    (ar : m*n*(m^2-n^2)=d^2) :
    ∃ A B C D : ℤ, 0 < A ∧ 0 < C ∧ 0 < D ∧
      m=A^2 ∧ n=B^2 ∧ m+n=C^2 ∧ m-n=D^2 := by
  have cp := Int.isCoprime_iff_gcd_eq_one.mpr co
  have l := Int.isCoprime_iff_gcd_eq_one.mpr co'
  rw [mul_assoc] at l
  have k : IsCoprime (m*n) (m^2-n^2) := l.of_mul_right_right.symm
  obtain ⟨x,r⟩ := square (mul_pos mp np) k ar
  obtain ⟨u,v⟩ := square (show 0 < m^2-n^2 by nlinarith only [mp,np,mn])
    k.symm (c:=d) (by rw [mul_comm];exact ar)
  obtain ⟨A,a1,a2⟩ := positive_root mp (square mp cp r)
  obtain ⟨B,b⟩ := square np cp.symm (c:=x) (by rw [mul_comm];exact r)
  have p : (m+n)*(m-n)=u^2 := by rw [← v];ring
  have t := outer co par
  obtain ⟨C,c1,c2⟩ := positive_root (by omega : 0 < m+n) (square (by omega) t p)
  obtain ⟨D,d1,d2⟩ := positive_root (by omega : 0 < m-n)
    (square (by omega) t.symm (c:=u) (by rw [mul_comm];exact p))
  exact ⟨A,B,C,D,a1,c1,d1,a2,b,c2,d2⟩

end A366724.Descent
#print axioms A366724.Descent.outer
#print axioms A366724.Descent.split
