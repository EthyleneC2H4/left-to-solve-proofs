import ForkEntry
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Positivity
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Data.Int.ModEq

/- PlumbQuartic -/
section
namespace A366724.Plumb
open Finset 
noncomputable section

variable {R : Type} [CommRing R]

structure Bin (R : Type) where
  a : R
  b : R
  c : R
  d : R
  e : R

namespace Bin

variable (f : Bin R)

def I := 12*f.a*f.e-3*f.b*f.d+f.c^2
def J := 72*f.a*f.c*f.e+9*f.b*f.c*f.d-27*f.a*f.d^2-27*f.b^2*f.e-2*f.c^3

def shift (t : R) : Bin R :=
  ⟨f.a,4*f.a*t+f.b,6*f.a*t^2+3*f.b*t+f.c,4*f.a*t^3+3*f.b*t^2+2*f.c*t+f.d,
   f.a*t^4+f.b*t^3+f.c*t^2+f.d*t+f.e⟩

def N := 3*f.d^2-8*f.c*f.e
def V := f.d^3-4*f.c*f.d*f.e+8*f.b*f.e^2

theorem shift_I (t : R) : (f.shift t).I=f.I := by simp only [shift,I];ring

theorem shift_J (t : R) : (f.shift t).J=f.J := by simp only [shift,J];ring

theorem link : f.N^3-48*f.I*f.e^2*f.N-64*f.J*f.e^3=27*f.V^2 := by
  simp only [I,J,N,V]
  ring

end Bin

def affine {I J : ℚ} (x y : ℚ) := y^2=x^3-27*I*x-27*J

theorem point (f : Bin ℚ) (t q : ℚ) (v : (f.shift t).e=q^2) (p : q ≠ 0) :
    ∃ x y, affine (I:=f.I) (J:=f.J) x y := by
  refine ⟨3*(f.shift t).N/(4*q^2),27*(f.shift t).V/(8*q^3),?_⟩
  have e := (f.shift t).link
  rw [f.shift_I,f.shift_J,v] at e
  unfold affine
  field_simp
  linear_combination -1728*e

end
end A366724.Plumb
#print axioms A366724.Plumb.Bin.shift_I
#print axioms A366724.Plumb.Bin.shift_J
#print axioms A366724.Plumb.Bin.link
#print axioms A366724.Plumb.point
end

/- PlumbMap -/
section
namespace A366724.Plumb
open Finset 
noncomputable section

variable {R : Type} [CommRing R]
variable (a b c d x y : R)

def poly := x^3+a*x*y^2+b*y^3+c*x+d
def dx := 3*x^2+a*y^2+c
def dy := 2*a*x*y+3*b*y^2

def cover : Bin R :=
  let A := dx a c x y
  let B := dy a b x y
  let u := 3*x
  let v := 2*a*y
  let w := a*x+3*b*y
  ⟨u^2-4*A,2*u*v-4*B,v^2+2*u*w-4*a*A,2*v*w-4*(a*B+b*A),w^2-4*b*B⟩

def invI := 16*a^2*c^2
def invJ := 16*(8*a^3*c^3+108*a^3*d^2+108*b^2*c^3+729*b^2*d^2)

theorem first : (cover a b c x y).I=invI a c := by
  simp only [cover,Bin.I,dx,dy,invI]
  ring

set_option maxHeartbeats 800000 in
theorem second (h : poly a b c d x y=0) : (cover a b c x y).J=invJ a b c d := by
  simp only [cover,Bin.J,dx,dy,invJ]
  unfold poly at h
  linear_combination 432*(4*a^3+27*b^2)*(x^3+a*x*y^2+b*y^3+c*x-d)*h

def term (t : R) := 3*x*t^2+2*a*y*t+(a*x+3*b*y)

theorem value_at (t : R) :
    ((cover a b c x y).shift t).e=(term a b x y t)^2 -
      4*(dx a c x y*t+dy a b x y)*(t^3+a*t+b) := by
  simp only [cover,Bin.shift,term]
  ring

end
end A366724.Plumb
#print axioms A366724.Plumb.first
#print axioms A366724.Plumb.second
#print axioms A366724.Plumb.value_at
end

/- PlumbTangent -/
section
namespace A366724.Plumb
open Finset 
noncomputable section

variable {R : Type} [CommRing R]
variable (a b c d x y : R)

def hess :=
  let A := dx a c x y
  let B := dy a b x y
  3*x*B^2-2*a*y*A*B+(a*x+3*b*y)*A^2

def scale := -2*c*x-3*d

theorem formula (h : poly a b c d x y=0) :
    y^2*hess a b c x y=3*x*(scale c d x)^2+2*c*scale c d x*dx a c x y+
      (c*x+3*d)*(dx a c x y)^2 := by
  let A := dx a c x y
  let B := dy a b x y
  have e : y*B=scale c d x-x*A := by
    unfold A B dx dy scale
    unfold poly at h
    linear_combination 3*h
  have k : y^2*hess a b c x y =
      3*x*(y*B)^2-2*a*y^2*A*(y*B)+(a*x*y^2+3*b*y^3)*A^2 := by
    change y^2*(3*x*B^2-2*a*y*A*B+(a*x+3*b*y)*A^2)=_
    ring
  rw [k,e]
  unfold A dx scale
  unfold poly at h
  linear_combination 3*(3*x^2+a*y^2+c)^2*h

theorem tangent {a b c d x y : ℚ} (h : poly a b c d x y=0)
    (p : dx a c x y ≠ 0) (q : hess a b c x y ≠ 0) :
    ∃ r s, affine (I:=invI a c) (J:=invJ a b c d) r s := by
  let t := -(dy a b x y) / dx a c x y
  have k : term a b x y t ≠ 0 := by
    have g : (dx a c x y)^2 * term a b x y t=hess a b c x y := by
      unfold term t hess
      dsimp only
      field_simp
      ring
    exact right_ne_zero_of_mul (g.symm ▸ q)
  rw [← first a b c x y,← second a b c d x y h]
  apply point _ t _ _ k
  rw [value_at,show dx a c x y*t+dy a b x y=0 by
    unfold t;rw [mul_div_cancel₀ _ p,neg_add_cancel],mul_zero,zero_mul,sub_zero]

end
end A366724.Plumb
#print axioms A366724.Plumb.formula
#print axioms A366724.Plumb.tangent
end
