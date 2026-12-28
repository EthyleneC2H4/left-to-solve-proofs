import QuarticPlanes
namespace A366724.Pencil
open Planes

def A {R : Type} [CommRing R] (t : R) := t^2-12
def B {R : Type} [CommRing R] (t : R) := t+4

def cubic {R : Type} [CommRing R] (t x u w : R) :=
  x^3+A t*x*u^2-4*B t*u^3-29*x*w^2+192*w^3

def dX {R : Type} [CommRing R] (t x u w : R) := 3*x^2+A t*u^2-29*w^2
def dU {R : Type} [CommRing R] (t x u : R) := 2*u*(A t*x-6*B t*u)
def dW {R : Type} [CommRing R] (x w : R) := 2*w*(288*w-29*x)

def scale (m d : ℕ) : ℚ := (m:ℚ)*(m+d)/d
def slope (m d : ℕ) : ℚ := (d:ℚ)/scale m d
def center (a m d : ℕ) : ℚ := 2*((a:ℚ)+m+d)+1-d-2*scale m d

theorem moment {m d : ℕ} (mp : 1 ≤ m) (dp : 1 ≤ d) :
    0 < scale m d ∧ 0 < slope m d := by
  have m1 : 0 < m := mp
  have d1 : 0 < d := dp
  unfold slope scale
  constructor <;> positivity

theorem identity (a m d : ℕ) (mp : 1 ≤ m) (dp : 1 ≤ d) :
    ((value24 a:ℚ) + value24 (a+(m+d)+m)-2*value24 (a+(m+d))) =
      -(d:ℚ)/2*cubic (slope m d) (center a m d) (scale m d) 1 := by
  have p : (d:ℚ)≠0 := Nat.cast_ne_zero.mpr (show 0 < d from dp).ne'
  unfold slope cubic A B center
  unfold value24
  push_cast
  unfold scale
  have b : (m:ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (show 0 < m from mp).ne'
  have t : (m:ℚ)+d ≠ 0 := by have : 0 < m := mp;positivity
  field_simp
  ring

theorem positive {a m d : ℕ} (mp : 1 ≤ m) (dp : 1 ≤ d)
    (e : value24 a+value24 (a+(m+d)+m)=2*value24 (a+(m+d))) :
    cubic (slope m d) (center a m d) (scale m d) 1=0 := by
  have p : (d:ℚ)≠0 := Nat.cast_ne_zero.mpr (show 0 < d from dp).ne'
  have t := identity a m d mp dp
  have q : (value24 a:ℚ)+value24 (a+(m+d)+m)=2*value24 (a+(m+d)) := by
    exact_mod_cast e
  rw [q,sub_self] at t
  exact (mul_eq_zero.mp t.symm).resolve_left (div_ne_zero (neg_ne_zero.mpr p) (by decide))

end A366724.Pencil
#print axioms A366724.Pencil.identity
#print axioms A366724.Pencil.positive
