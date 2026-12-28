import ValeHalf
import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
import Mathlib.Tactic.Abel

namespace A366724.Vale.MW
open WeierstrassCurve WeierstrassCurve.Affine
noncomputable section

def W : Affine ℚ := ⟨0,-3,0,-3453984,-526625028864⟩

variable {x y z t : ℚ}
theorem on_iff (x y : ℚ) : W.Equation x y ↔ y^2=cubic x := by
  rw [equation_iff]
  norm_num [W,cubic,sub_eq_add_neg]

theorem different (h : y^2=cubic x) : y ≠ -y :=
  fun e ↦ Chord.nonzero h (by linarith only [e])

theorem smooth (h : y^2=cubic x) : W.Nonsingular x y := by
  rw [nonsingular_iff,on_iff]
  exact ⟨h,Or.inr (by simpa [W] using different h)⟩

def pt (h : y^2=cubic x) : W.Point := .some x y (smooth h)

def coord : W.Point → ℚ
  | .zero => 0
  | .some u _ _ => u

theorem hx (f : y^2=cubic x) : 0 < x := by
  obtain ⟨P,rfl⟩ := model f
  exact div_pos (by exact_mod_cast P.npos) (by exact_mod_cast P.vp)

theorem neg (x y : ℚ) : W.negY x y= -y := by simp [negY,W]

theorem negate (p : y^2=cubic x) : -pt p=pt (show (-y)^2=cubic x by rwa [neg_sq]) := by
  rw [pt,Point.neg_some,pt,Point.some.injEq]
  exact ⟨rfl,neg x y⟩

theorem coord_neg (R : W.Point) : coord (-R)=coord R := by
  cases R with
  | zero => rfl
  | some _ _ h => rw [Point.neg_some]; rfl

theorem same {A B : W.Point} (h : coord A=coord B) : A=B ∨ A= -B := by
  cases A with
  | zero =>
    cases B with
    | zero => exact .inl rfl
    | some x y f => exact ((hx ((on_iff x y).mp f.1)).ne h).elim
  | some x y f =>
    cases B with
    | zero => exact ((hx ((on_iff x y).mp f.1)).ne' h).elim
    | some z t g => exact Point.X_eq_iff.mp h

theorem add_x (x z l : ℚ) : W.addX x z l=l^2-x-z+3 := by
  simp [addX,W]
  ring

theorem addition (p : y^2=cubic x) (q : t^2=cubic z) (e : x ≠ z) :
    coord (pt p+pt q)=Chord.step x y z t := by
  rw [pt,pt,Point.add_of_X_ne e,coord,add_x,slope_of_X_ne e]
  rfl

theorem twice (p : y^2=cubic x) : dup (coord (pt p+pt p)) x := by
  have h : y ≠ W.negY x y := by rw [neg];exact different p
  rw [pt,Point.add_self_of_Y_ne h,coord,add_x,slope_of_Y_ne rfl h,neg,dup,← p]
  have u := Chord.nonzero p
  simp only [W,Vale.slope,zero_mul,sub_zero]
  rw [show y- -y=2*y by ring]
  field_simp
  ring

theorem no_two {A : W.Point} (e : A+A=0) : A=0 := by
  cases A with
  | zero => rfl
  | some x y h =>
    have n : y ≠ W.negY x y := by rw [neg];exact different ((on_iff x y).mp h.1)
    rw [Point.add_self_of_Y_ne n] at e
    exact (Point.some_ne_zero _ e).elim

theorem double {A : W.Point} (q : t^2=cubic z) (e : dup (coord A) z) :
    ∃ B : W.Point, coord B=z ∧ A=B+B := by
  have d := twice q
  rw [dup,← q] at d e
  have nz := Chord.nonzero q
  have f : coord A=coord (pt q+pt q) := by
    have g := mul_left_cancel₀ (by positivity : 4*t^2 ≠ 0) (e.trans d.symm)
    linarith only [g]
  rcases same f with v|v
  · exact ⟨pt q,rfl,v⟩
  exact ⟨-pt q,coord_neg _,by rw [v,neg_add]⟩

end
end A366724.Vale.MW
#print axioms A366724.Vale.MW.double
#print axioms A366724.Vale.MW.no_two
