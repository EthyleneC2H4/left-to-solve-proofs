import PlumbForm
import RayDiscriminant

/- PlumbDisc -/
section
namespace A366724.Plumb
open Finset 
noncomputable section

variable (a b c d : ℚ)

def delta (I J : ℚ) := 4*I^3-J^2

theorem decomp : delta (invI a c) (invJ a b c d)=
    -6912*(4*a^3+27*b^2)*(4*c^3+27*d^2)*(4*a^3*d^2+4*b^2*c^3+27*b^2*d^2) := by
  unfold delta invI invJ
  ring

theorem reduced_delta :
    delta (invI a (-29)) (invJ a (-4*b) (-29) 192) =
       -1588582416384 * (a^3+108*b^2) * (2304*a^3+224443*b^2) := by
  rw [decomp]
  ring

theorem nonzero {I J r s : ℚ} (h : delta I J ≠ 0)
    (e : affine (I:=I) (J:=J) r s) : 3*r^2-27*I ≠ 0 ∨ 2*s ≠ 0 := by
  by_contra! f
  apply h
  have a : I=r^2/9 := by linarith only [f.1]
  have b : s=0 := by linarith only [f.2]
  have c : J= -2*r^3/27 := by
    unfold affine at e
    rw [a,b] at e
    linarith only [e]
  rw [delta,a,c]
  ring

end
end A366724.Plumb
#print axioms A366724.Plumb.decomp
#print axioms A366724.Plumb.reduced_delta
#print axioms A366724.Plumb.nonzero
end

/- PlumbUniform -/
section
namespace A366724.Plumb
open Finset 
noncomputable section

open Fork
variable {x y u v g a r t : ℤ}

def slope (u v : ℤ) := (v:ℚ)^2 / M u v
def weight (u v : ℤ) := (M u v:ℚ)*v
def K (t : ℚ) := invI (t^2-12) (-29)
def L (t : ℚ) := invJ (t^2-12) (-4*(t+4)) (-29) 192
def position (a u v g : ℤ) := location a u v g / (weight u v)^2

theorem change_data (p : 0 < u) (q : 0 < v) :
    0 < slope u v ∧ 0 < weight u v ∧
    invI (A u v:ℚ) (C v)=weight u v^4*K (slope u v) ∧
    invJ (A u v:ℚ) (B u v) (C v) (D v)=weight u v^6*L (slope u v) := by
  have h : (0:ℚ) < M u v := by unfold M;positivity
  unfold slope weight
  refine ⟨by positivity,by positivity,?_,?_⟩
  · unfold K invI A C
    push_cast
    field_simp
  unfold L invJ A B C D
  push_cast
  field_simp

theorem uniform (p : 0 < a) (h : Ray u v g) (k : AP a u v g) :
    ∃ s : ℚ, s^2=(position a u v g)^3-27*K (slope u v)*position a u v g-27*L (slope u v) := by
  obtain ⟨_,w,r,t⟩ := change_data h.up h.vp
  obtain ⟨s,e⟩ := coordinate p h k
  unfold affine at e
  rw [r,t] at e
  refine ⟨s/weight u v^3,?_⟩
  unfold position
  field_simp
  linear_combination e

end
end A366724.Plumb
#print axioms A366724.Plumb.change_data
#print axioms A366724.Plumb.uniform
end

/- PlumbValid -/
section
namespace A366724.Plumb
open Finset 
noncomputable section

open Fork
variable {x y u v g a r t : ℤ}

theorem nonsingular {t : ℚ} (p : 0 < t) : delta (K t) (L t) ≠ 0 := by
  unfold K L
  rw [reduced_delta]
  exact mul_ne_zero (mul_ne_zero (by norm_num) (Pencil.infinity p).ne') (Pencil.finite t)

def Certified (t r : ℚ) : Prop :=
  ∃ s : ℚ, s^2=r^3-27*K t*r-27*L t ∧ (3*r^2-27*K t ≠ 0 ∨ 2*s ≠ 0)

theorem necessary (p : 0 < a) (h : Ray u v g) (k : AP a u v g) :
    Certified (slope u v) (position a u v g) := by
  obtain ⟨s,e⟩ := uniform p h k
  exact ⟨s,e,nonzero (nonsingular (change_data h.up h.vp).1) e⟩

theorem no_ray (p : 0 < a) (h : Ray u v g)
    (r : ∀ z : ℚ, ¬Certified (slope u v) z) : ¬ AP a u v g :=
  fun k ↦ r _ (necessary p h k)

end
end A366724.Plumb
#print axioms A366724.Plumb.nonsingular
#print axioms A366724.Plumb.necessary
#print axioms A366724.Plumb.no_ray
end
