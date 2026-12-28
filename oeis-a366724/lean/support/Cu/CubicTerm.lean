import Contact17Mix
namespace A366724.Jet
open Series

abbrev Index := Fin 4
abbrev Vec (R : Type) := Index → R
abbrev Key := Index × Index × Index
abbrev Form := List (ℤ × Key)
abbrev Line := List (ℤ × Index)

def product {R : Type} [CommRing R] (x : Vec R) (t : Key) :=
  x t.1*x t.2.1*x t.2.2

noncomputable def tangent (x y : Vec ℝ) (t : Key) :=
  let (i,j,k) := t
  y i*x j*x k + y j*x i*x k + y k*x i*x j

noncomputable def f (z : ℝ) : Vec ℝ := fun i ↦ F i z
noncomputable def g (z : ℝ) : Vec ℝ := fun i ↦ L i z
noncomputable def charge (s : Vec ℝ) (z : ℝ) : Vec ℝ := fun i ↦ fee (s i)*H i z

noncomputable def pred (s : Vec ℝ) (y z : ℝ) (t : Key) :=
  y^3*product (f z) t + (29/2)*y*tangent (f z) (g z) t -
    tangent (f z) (charge s z) t

variable {y z : ℝ} {x s : Vec ℝ}

theorem cubic (p : ∀ i, Point i y z (x i) (s i)) (t : Key) :
    10^95*|product x t-pred s y z t| ≤ z^2 := by
  obtain ⟨i,j,k⟩ := t
  let a := x i-y*F i z
  let b := x j-y*F j z
  let c := x k-y*F k z
  have eq : product x (i,j,k)-pred s y z (i,j,k) =
      defect i y z (x i) (s i)*F j z*F k z +
      defect j y z (x j) (s j)*F i z*F k z +
      defect k y z (x k) (s k)*F i z*F j z +
      a*b*x k + a*c*(y*F j z) + b*c*(y*F i z) := by
    simp only [a,b,c,product,pred,tangent,f,g,defect,charge]
    ring
  rw [eq]
  exact add6
    (one_small (p i).sharp (p j).abs_F (p k).abs_F)
    (one_small (p j).sharp (p i).abs_F (p k).abs_F)
    (one_small (p k).sharp (p i).abs_F (p j).abs_F)
    (two_small (p i).fine (p i).rough (p j).rough (p k).raw_abs)
    (two_small (p i).fine (p i).rough (p k).rough (p j).approx_abs)
    (two_small (p i).fine (p j).rough (p k).rough (p i).approx_abs)

end A366724.Jet
#print axioms A366724.Jet.cubic
