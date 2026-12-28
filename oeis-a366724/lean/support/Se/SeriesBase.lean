import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
namespace A366724.Series

abbrev Poly := List ℤ

def val (x : ℝ) : Poly → ℝ
  | [] => 0
  | a::p => a+x*val x p

def weight : Poly → ℕ
  | [] => 0
  | a::p => a.natAbs+weight p

def scale (c : ℤ) (p : Poly) := p.map (c*·)

def add : Poly → Poly → Poly
  | p,[] => p
  | [],q => q
  | a::p,b::q => (a+b)::add p q

def mul : Poly → Poly → Poly
  | [],_ => []
  | a::p,q => add (scale a q) (0::mul p q)

infixl:65 " +ₚ " => add
infixl:70 " *ₚ " => mul

theorem sum (x : ℝ) (p q : Poly) : val x (p +ₚ q)=val x p + val x q := by
  induction p generalizing q with
  | nil => cases q <;> simp [add,val]
  | cons a p ih =>
    cases q with
    | nil => simp [add,val]
    | cons b q => rw [add,val,val,val,ih,Int.cast_add];ring

theorem factor (x : ℝ) (c : ℤ) (p : Poly) : val x (scale c p) = c*val x p := by
  induction p with
  | nil => simp [scale,val]
  | cons a p ih =>
    rw [show scale c (a::p)=c*a::scale c p from rfl,val,ih,val,Int.cast_mul]
    ring

theorem prod (x : ℝ) (p q : Poly) : val x (p *ₚ q)=val x p*val x q := by
  induction p with
  | nil => simp [mul,val]
  | cons a p ih => rw [mul,sum,factor,val,ih,val,Int.cast_zero];ring

end A366724.Series
#print axioms A366724.Series.sum
#print axioms A366724.Series.prod
