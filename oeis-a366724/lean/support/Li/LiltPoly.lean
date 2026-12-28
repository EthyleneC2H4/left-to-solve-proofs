import LiltArc
import Mathlib.Tactic.ComputeDegree

namespace A366724.Lilt
open Filter
open scoped Topology
noncomputable section

open Polynomial Bivariate

def firstPoly (a b c : ℚ) (n : ℕ) : Polynomial ℚ :=
  C (4*(n:ℚ)^2) * (X+C a*X^2+C b*X^3+C c*X^4)

def secondPoly (a b c : ℚ) (n : ℕ) : Polynomial ℚ :=
  C (2*(n:ℚ)^2) * (1+2*C a*X+3*C b*X^2+4*C c*X^3)

theorem first_bound (a b c : ℚ) (n : ℕ) : (firstPoly a b c n).natDegree ≤ 4 := by
  unfold firstPoly
  compute_degree

theorem polynomial_deriv (a b c : ℚ) (n : ℕ) :
    derivative (firstPoly a b c n)=2*secondPoly a b c n := by
  unfold firstPoly secondPoly
  simp only [map_add,derivative_mul,derivative_C,derivative_X,derivative_pow,map_mul,
    map_pow,map_ofNat]
  norm_num
  simp only [map_ofNat]
  ring

theorem toC (a : ℚ) : algebraMap ℚ ℂ a = (a:ℂ) := rfl

theorem first_apply (a b c : ℚ) (n : ℕ) (x : ℂ) :
    aeval x (firstPoly a b c n)=4*(n:ℂ)^2*rhs (a:ℂ) b c x := by
  simp only [firstPoly,map_mul,map_add,map_pow,aeval_C,aeval_X,toC,
    rhs,curve]
  push_cast
  ring

theorem second_apply (a b c : ℚ) (n : ℕ) (x : ℂ) :
    aeval x (secondPoly a b c n)=2*(n:ℂ)^2*slope (a:ℂ) b c x := by
  simp only [secondPoly,map_mul,map_add,map_pow,aeval_C,aeval_X,toC,
    map_ofNat,map_one,slope]
  push_cast
  ring

theorem poly_system (a b c : ℚ) (n m : ℕ) :
    Orchid.Rule (C (firstPoly a b c n)) ((firstPoly a b c m).map C)
      (C (secondPoly a b c n)) ((secondPoly a b c m).map C) := by
  refine ⟨?_,Orchid.py_C _,Orchid.px_map _,?_⟩
  · rw [Orchid.px_C,polynomial_deriv,map_mul,map_ofNat]
  rw [Orchid.py_map,polynomial_deriv,Polynomial.map_mul,← one_add_one_eq_two,Polynomial.map_add,
    Polynomial.map_one,one_add_one_eq_two]

theorem poly_sizes (a b c : ℚ) (n m : ℕ) :
    Orchid.Sizes (C (firstPoly a b c n)) ((firstPoly a b c m).map C) := by
  constructor
  · rw [Orchid.dx,swap_C];exact natDegree_map_le.trans (first_bound _ _ _ _)
  · simp [Orchid.dy]
  · simp [Orchid.dx,swap_map_C]
  · exact natDegree_map_le.trans (first_bound _ _ _ _)

theorem line_Y (p : Polynomial ℚ) (x y : ℂ → ℂ) (t : ℂ) :
    Orchid.line (p.map C) x y t=aeval (y t) p := by
  rw [Orchid.line,← swap_C,aevalAeval_swap,aevalAeval_C]

end
end A366724.Lilt
#print axioms A366724.Lilt.first_apply
#print axioms A366724.Lilt.second_apply
#print axioms A366724.Lilt.poly_system
#print axioms A366724.Lilt.poly_sizes
#print axioms A366724.Lilt.line_Y

