import HorizonInts
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.Abel
import Mathlib.Data.Finset.Lattice.Fold

/-! The marked point on the cubic at infinity and growth of its denominators. -/
namespace A366724.Horizon
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

def W : Affine ℚ := ⟨0,0,0,-162,0⟩

theorem on_iff (x y : ℚ) : W.Equation x y ↔ y^2=x^3-162*x := by
  rw [equation_iff]
  norm_num [W,sub_eq_add_neg]

theorem regular : W.Nonsingular (-8) (-28) := by
  rw [nonsingular_iff,on_iff]
  norm_num [W]

def mark : W.Point := .some _ _ regular

def abscissa : W.Point → ℚ
  | .zero => 0
  | .some x _ _ => x

theorem neg (x y : ℚ) : W.negY x y= -y := by
  simp [negY,W]

theorem chord (x z l : ℚ) : W.addX x z l=l^2-x-z := by
  simp [addX,W]

theorem twice {x y : ℚ} (h : W.Nonsingular x y) (u : y ≠ 0) :
    let q := Point.some _ _ h
    4*(x^3-162*x)*abscissa (q+q)=(x^2+162)^2 := by
  have n : y ≠ W.negY x y := by rw [neg]; exact fun e ↦ u (by linarith)
  dsimp only
  rw [Point.add_self_of_Y_ne n,abscissa,chord,slope_of_Y_ne rfl n,neg]
  have t := (on_iff _ _).mp h.1
  rw [← t]
  change 4*y^2*(((3*x^2+2*0*x+ -162-0*y)/(y- -y))^2-x-x)=(x^2+162)^2
  rw [show y- -y=2*y by ring]
  field_simp
  linear_combination -32*x*t

theorem first : Deep 1 (abscissa (mark+mark)) := by
  refine ⟨12769,784,by decide,by decide,?_⟩
  have t := twice regular (by norm_num)
  change 4*((-8:ℚ)^3-162*(-8))*abscissa (mark+mark)=((-8:ℚ)^2+162)^2 at t
  push_cast
  linarith

theorem long (n : ℕ) : ∃ k : ℕ, Deep (n+1) (abscissa (k • mark)) := by
  induction n with
  | zero => exact ⟨2,by rw [two_smul];exact first⟩
  | succ n ih =>
    obtain ⟨k,z⟩ := ih
    refine ⟨k+k,?_⟩
    rw [add_smul]
    generalize k • mark=q at *
    cases q with
    | zero =>
      have h := not_root z
      simp [abscissa] at h
    | some x y h =>
      apply deepen z
      apply twice h
      intro e
      apply not_root z
      rw [abscissa,← (on_iff x y).mp h.1,e]
      norm_num

theorem infinite (n : ℕ) (hp : 0 < n) : n • mark ≠ 0 := by
  intro hn
  let f (j : ℕ) := (abscissa (j • mark)).den
  let bound := (Finset.range n).sup f
  obtain ⟨k,z⟩ := long bound
  have h : (k%n) • mark = k • mark := by
    calc
      _ = (k%n + n*(k/n)) • mark := by
        rw [add_smul,mul_comm n (k/n),mul_smul,hn,nsmul_zero,add_zero]
      _ = _ := by rw [Nat.mod_add_div]
  have a : f (k % n) ≤ bound := Finset.le_sup (f:=f) (Finset.mem_range.mpr (Nat.mod_lt _ hp))
  unfold f at a
  rw [h] at a
  exact (not_lt_of_ge a) (lt_trans (Nat.lt_succ_self _) (depth_bound z))

end
end A366724.Horizon
#print axioms A366724.Horizon.infinite
