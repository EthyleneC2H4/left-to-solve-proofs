import CubicTight
import CubicEvenSheet
import CubicOddSheet

namespace A366724.Jet
open Series

def shift0 (w : Sheet) (s : Vec ℤ) :=
  dot (fun i ↦ 192+48*s i : Vec ℤ) w.constant

def across (s : Vec ℤ) := s 0-s 3
def innerDiff (s : Vec ℤ) := s 1-s 2
def bend (s : Vec ℤ) := s 0-s 1-s 2+s 3
noncomputable def realVec (s : Vec ℤ) : Vec ℝ := fun i ↦ s i

set_option maxHeartbeats 1000000 in
theorem even_eq (y z : ℝ) (s : Vec ℤ) :
    evenSheet.model (realVec s) y z + shift0 evenSheet s =
    z*A (across s) (innerDiff s) (y*z^5) := by
  simp only [Sheet.model,Sheet.v3,Sheet.v1,Sheet.v0,dot,shift0,across,innerDiff,
    A,P,a3,a1,realVec,ratio,fee]
  norm_num [evenSheet,list4]
  ring

set_option maxHeartbeats 1000000 in
theorem odd_eq (y z : ℝ) (s : Vec ℤ) :
    oddSheet.model (realVec s) y z + shift0 oddSheet s =
    z^2*B (across s) (innerDiff s) (y*z^5)-z*shift*bend s := by
  simp only [Sheet.model,Sheet.v3,Sheet.v1,Sheet.v0,dot,shift0,across,innerDiff,
    B,Q,b3,b1,realVec,ratio,fee,bend,shift]
  norm_num [oddSheet,list4]
  ring

theorem excludes {x s : Vec ℤ} {y z : ℝ}
    (slot : ∀ i, 0 ≤ s i ∧ s i ≤ 9)
    (p : ∀ i, Point i y z (x i) (s i)) : False := by
  have a : |across s| ≤ 9 := by
    have := slot 0
    have := slot 3
    rw [abs_le]
    unfold across
    omega
  have b : |innerDiff s| ≤ 9 := by
    have := slot 1
    have := slot 2
    rw [abs_le]
    unfold innerDiff
    omega
  have d : |bend s| ≤ 18 := by
    have := slot 0
    have := slot 1
    have := slot 2
    have := slot 3
    rw [abs_le]
    unfold bend
    omega
  let output (w : Sheet) := exactForm w.form x+shift0 w s
  have q : ∀ i, Point i y z (realVec x i) (realVec s i) := p
  apply impossible (i:=output evenSheet) (j:=output oddSheet) (p 0).fine.margin a b d
  · have f := Sheet.tight evenSheet_valid (by decide) q
    change 10^40*|exactForm evenSheet.form (realVec x) -
      evenSheet.model (realVec s) y z| ≤ z^(1+0) at f
    rw [← even_eq,show output evenSheet=exactForm evenSheet.form x+shift0 evenSheet s from rfl,
      Int.cast_add,cast_form,add_sub_add_right_eq_sub,
      ← show realVec x=(fun i ↦ (x i:ℝ)) from rfl]
    simpa using f
  · have f := Sheet.tight oddSheet_valid (by decide) q
    have h := odd_eq y z s
    unfold output
    rw [Int.cast_add,cast_form,← show realVec x=(fun i ↦ (x i:ℝ)) from rfl,
      show ((exactForm oddSheet.form (realVec x):ℝ)+
          shift0 oddSheet s + z*shift*bend s -
          z^2*B (across s) (innerDiff s) (y*z^5)) =
          exactForm oddSheet.form (realVec x) - oddSheet.model (realVec s) y z by
            linarith only [h]]
    exact f

end A366724.Jet
#print axioms A366724.Jet.even_eq
#print axioms A366724.Jet.odd_eq
#print axioms A366724.Jet.excludes
