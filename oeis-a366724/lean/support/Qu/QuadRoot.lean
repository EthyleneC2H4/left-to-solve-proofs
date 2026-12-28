import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Rat.Lemmas
import Mathlib.Tactic.IntervalCases
namespace A366724.Planes
variable {x y : ℚ} {a b c : ℤ}

theorem integer (e : x^3=(a:ℚ)*x^2+b*x+c) : ∃ z : ℤ, x=z := by
  have rel : x.num^3=(x.den:ℤ)*(a*x.num^2+b*x.num*x.den+c*x.den^2) := by
    have w : (x.den:ℚ) ≠ 0 := by exact_mod_cast x.den_nz
    have k : (x.num:ℚ) = x*x.den := (div_eq_iff w).mp x.num_div_den
    apply Int.cast_injective (α:=ℚ)
    push_cast
    rw [k]
    linear_combination (x.den:ℚ)^3 * e
  have t : (x.den:ℤ) ∣ x.num^3 := ⟨_,rel⟩
  have u := Int.natAbs_dvd_natAbs.mpr t
  rw [Int.natAbs_pow,Int.natAbs_natCast] at u
  have v := (x.reduced.symm.pow_right 3).eq_one_of_dvd u
  refine ⟨x.num,?_⟩
  have r := x.num_div_den
  rw [v,Nat.cast_one,div_one] at r
  exact r.symm

theorem integral_pair (e : x+y=a) (f : x*y=b) :
    (∃ z : ℤ, x=z) ∧ (∃ z : ℤ, y=z) := by
  constructor
  · apply integer (a:=a) (b:=-b) (c:=0)
    push_cast
    linear_combination x^2*e-x*f
  apply integer (a:=a) (b:=-b) (c:=0)
  push_cast
  linear_combination y^2*e-y*f

structure Fourth (R : Type) where
  a : R
  b : R
  c : R
  d : R
  e : R

def rootPoly {R : Type} [CommRing R] (h : Fourth R) (z : R) :=
  z^3-h.c*z^2+(h.b*h.d-4*h.a*h.e)*z+4*h.a*h.c*h.e-h.a*h.d^2-h.b^2*h.e

def promote {R S : Type} (f : R → S) (h : Fourth R) : Fourth S :=
  ⟨f h.a,f h.b,f h.c,f h.d,f h.e⟩

def value {R : Type} [CommRing R] (h : Fourth R) (u : R) :=
  h.a*u^4+h.b*u^3+h.c*u^2+h.d*u+h.e

theorem identify {p q : Fourth ℚ} (h : ∀ u, value p u=value q u) : p=q := by
  have x := h 0
  have y := h 1
  have z := h (-1)
  have a := h 2
  have b := h (-2)
  cases p
  cases q
  simp only [value] at x y z a b
  congr 1 <;> linarith only [x,y,z,a,b]

structure Tri where
  a : ℚ
  b : ℚ
  c : ℚ

def triple (p q : Tri) : Fourth ℚ :=
  ⟨p.a*q.a,p.a*q.b+p.b*q.a,p.a*q.c+p.b*q.b+p.c*q.a,p.b*q.c+p.c*q.b,p.c*q.c⟩

def triVal (p : Tri) (t : ℚ) := p.a*t^2+p.b*t+p.c
def mid (p q : Tri) := p.a*q.c+p.c*q.a

theorem quart (p q : Tri) (t : ℚ) : value (triple p q) t=triVal p t*triVal q t := by
  simp only [value,triple,triVal]
  ring

theorem root (p q : Tri) : rootPoly (triple p q) (mid p q)=0 := by
  simp only [rootPoly,triple,mid]
  ring

end A366724.Planes
#print axioms A366724.Planes.integer
#print axioms A366724.Planes.root
