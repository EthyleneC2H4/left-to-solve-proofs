import Mathlib.Algebra.Squarefree.Basic
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
namespace A366724.Vista
def D : ℤ := 10^45
def A : ℤ := 1189207115002721066717499970560475915292972093
def Q (x : ℤ) := x^4-58*x^2+768*x
def E (x y : ℤ) := A*x-D*y

theorem dpos : 0 < D := by decide +kernel
theorem apos : D < A := by decide +kernel
theorem root : 2*D^4 < A^4 ∧ A^4 ≤ 2*D^4+16*D^3 := by decide +kernel

variable {z x y b t Z e : ℤ}

theorem frame (lo : 1000 ≤ x) (s : 0 ≤ z) (v : x ≤ y)
    (r : y+z ≤ 2*x) (f : Q z+Q y=2*Q x) :
    0 < 2*x^4-y^4 ∧ 2*x^4-y^4 ≤ z^4+116*x^2 := by
  have xp : 0 < x := by omega
  have low : 0 ≤ Q z := by
    unfold Q
    rcases le_or_gt z 10 with h|h
    · nlinarith only [mul_nonneg s (show 0 ≤ 10-z by omega),s,
        pow_nonneg s 4]
    nlinarith only [s,show (0:ℤ) ≤ z^2*(z^2-58) by
      exact mul_nonneg (sq_nonneg _) (by nlinarith)]
  have bound : 4*y < 5*x := by
    by_contra! bad
    have w := pow_le_pow_left₀ (by positivity : (0:ℤ) ≤ 5*x) bad 4
    have a : 0 ≤ x^2*(x^2-100000) := mul_nonneg (sq_nonneg _) (by nlinarith)
    have a1 : y^2 ≤ 4*x^2 := by
      have t : 0 ≤ (2*x-y)*(2*x+y) := mul_nonneg (by omega) (by omega)
      linarith only [t]
    unfold Q at f low
    linarith only [f,low,a,a1,w,v,lo,show (x:ℤ) ≤ x^2 by nlinarith]
  have c : 16*y^2 ≤ 25*x^2 := by
    have w := pow_le_pow_left₀ (by omega : (0:ℤ) ≤ 4*y) bound.le 2
    linarith only [w]
  unfold Q at f low
  constructor
  · linarith only [f,low,c,v,lo,show 1000*x ≤ x^2 by nlinarith]
  linarith only [f,r,sq_nonneg z,sq_nonneg y]

theorem approx (xp : 0 < x) (v : x ≤ y) (pos : 0 < 2*x^4-y^4)
    (up : 2*x^4-y^4 ≤ z^4+116*x^2) :
    0 ≤ E x y ∧ 4*x^3*E x y ≤ D*(116*x^2+z^4)+16*x^4 := by
  have d := dpos
  have w := apos
  have bp : 0 < D*x := by positivity
  have i := mul_le_mul_of_nonneg_left v d.le
  have l := mul_le_mul_of_nonneg_right w.le xp.le
  have ab : D*y ≤ A*x := by
    by_contra! u
    have g := pow_le_pow_left₀ (bp.le.trans l) u.le 4
    have k := mul_lt_mul_of_pos_right root.1 (pow_pos xp 4)
    have m := mul_pos (pow_pos d 4) pos
    linarith only [g,k,m]
  have lo : D*x ≤ D*y := i
  have a1 := pow_le_pow_left₀ bp.le lo 3
  have f : 4*(D*x)^3*(A*x-D*y) ≤ (A*x)^4-(D*y)^4 := by
    have k : 0 ≤ (A*x-D*y)^2*((A*x)^2+2*(A*x)*(D*y)+3*(D*y)^2) := by
      exact mul_nonneg (sq_nonneg _) (by have j := bp.trans_le lo;have k := j.trans_le ab;positivity)
    linarith only [k,mul_le_mul_of_nonneg_right a1 (sub_nonneg.mpr ab)]
  refine ⟨sub_nonneg.mpr ab,?_⟩
  apply le_of_mul_le_mul_left _ (pow_pos d 3)
  unfold E
  linarith only [f,mul_le_mul_of_nonneg_right root.2 (pow_nonneg xp.le 4),
    mul_le_mul_of_nonneg_left up (pow_nonneg d.le 4)]

end A366724.Vista
#print axioms A366724.Vista.frame
#print axioms A366724.Vista.approx

