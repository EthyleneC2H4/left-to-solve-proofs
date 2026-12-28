import ArborScale

namespace A366724.Arbor
open Polynomial
noncomputable section

def picture {R : Type} [CommRing R] (x y : R) : triple R := ![1,x+y,x*y]

def Next {R : Type} [CommRing R] (W : WeierstrassCurve R) (x y a b : R) :=
  ∃ c : R, c ≠ 0 ∧ ∀ i, project W (picture x y) i=c*picture a b i

def base (W : WeierstrassCurve ℚ) := W.map (inc.comp C)

theorem scale {R : Type} [CommRing R] (W : WeierstrassCurve R)
    (x : triple R) (d : R) (i : Fin 3) :
    project W (fun j ↦ d*x j) i = d^2*project W x i := by
  fin_cases i <;> simp [project] <;> ring

def den (x y : K) := inc x.denom*inc y.denom

theorem den_pos (x y : K) : den x y ≠ 0 :=
  mul_ne_zero (RatFunc.algebraMap_ne_zero x.denom_ne_zero)
    (RatFunc.algebraMap_ne_zero y.denom_ne_zero)

theorem frame_eq (x y : K) : (fun i ↦ inc (pair x y i))=fun i ↦ den x y*picture x y i := by
  have h (t : K) : inc t.num=t*inc t.denom :=
    (div_eq_iff (RatFunc.algebraMap_ne_zero t.denom_ne_zero)).mp t.num_div_denom
  unfold pair
  rw [apply_join]
  ext1 i
  fin_cases i <;> simp [den,join,picture,h] <;> ring

theorem frame_step {W : WeierstrassCurve ℚ} [W.IsElliptic] {x y a b : K}
    (s : Next (base W) x y a b) :
    size a+size b=2*(size x+size y) := by
  obtain ⟨c,n,h⟩ := s
  rw [two_mul,eq_comm]
  apply ((pair_frame x y).transform W).equal (pair_frame a b)
    (div_ne_zero (mul_ne_zero (pow_ne_zero 2 (den_pos x y)) n) (den_pos a b))
  intro i
  have e := congrFun (apply_project (W.map C) (pair x y) inc) i
  rw [frame_eq,WeierstrassCurve.map_map] at e
  change inc _=project (base W) (fun j ↦ den x y*picture x y j) i at e
  rw [e,scale,h,show inc (pair a b i)=_ from congrFun (frame_eq a b) i]
  field_simp [den_pos]

end
end A366724.Arbor
#print axioms A366724.Arbor.scale
#print axioms A366724.Arbor.frame_eq
#print axioms A366724.Arbor.frame_step
