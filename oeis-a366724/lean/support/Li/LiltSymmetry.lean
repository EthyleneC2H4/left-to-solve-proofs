import LiltOrigin

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

variable {R : Type} [CommRing R]

def base (a b c x y : R) := (1-b*x*y)^2-4*c*x*y*(x+y+a*x*y)
def mix (a b c x y : R) := (x+y)*(1+b*x*y)+2*a*x*y+2*c*x^2*y^2
def sheet (a b c x y z : R) :=
  base a b c x y*z^2-2*mix a b c x y*z+(x-y)^2
def axis (a b c x y z : R) := base a b c x y*z-mix a b c x y
def shift (a b c x w y u : R) := mix a b c x y+2*w*u

theorem sides (a b c x y : R) :
    mix a b c x y^2-base a b c x y*(x-y)^2 = 4*rhs a b c x*rhs a b c y := by
  unfold base mix rhs curve
  ring

theorem corner (a b c x y z : R) : sheet a b c x y z=sheet a b c y z x := by
  unfold sheet base mix
  ring

theorem axis_sq (a b c x y z : R) :
    axis a b c x y z^2=base a b c x y*sheet a b c x y z+4*rhs a b c x*rhs a b c y := by
  rw [← sides]
  unfold axis sheet
  ring

theorem start_base (a b c y : R) : base a b c 0 y=1 := by unfold base;ring
theorem start_mix (a b c y : R) : mix a b c 0 y=y := by unfold mix;ring
theorem same_mix (a b c y : R) : mix a b c y y=2*rhs a b c y := by
  unfold mix rhs curve;ring

theorem shift_axis {a b c x w y u z : R}
    (s : base a b c x y*z=shift a b c x w y u) :
    axis a b c x y z=2*w*u := by rw [axis,s,shift];ring

theorem shifted {a b c x w y u z : R} [IsDomain R] (nx : base a b c x y ≠ 0)
    (p : w^2=rhs a b c x) (q : u^2=rhs a b c y)
    (s : base a b c x y*z=shift a b c x w y u) :
    sheet a b c x y z=0 := by
  have r := axis_sq a b c x y z
  rw [shift_axis s,← p,← q] at r
  apply mul_left_cancel₀ nx
  linear_combination -r

theorem shift_energy {a b c x y u z v : R} [IsDomain R]
    (s : sheet a b c x y z=0) (q : u^2=rhs a b c y)
    (p : 2*u ≠ 0) (w : 2*u*v= -axis a b c y z x) : v^2=rhs a b c z := by
  have l := axis_sq a b c y z x
  rw [← corner,s,← q,← neg_sq (axis a b c y z x),← w] at l
  apply mul_left_cancel₀ (pow_ne_zero 2 p)
  linear_combination l

end
end A366724.Lilt
#print axioms A366724.Lilt.sides
#print axioms A366724.Lilt.corner
#print axioms A366724.Lilt.shifted
#print axioms A366724.Lilt.shift_energy
