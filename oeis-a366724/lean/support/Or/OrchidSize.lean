import Mathlib.Algebra.Polynomial.Bivariate
import Mathlib.RingTheory.Polynomial.Resultant.Basic
import Mathlib.RingTheory.Polynomial.GaussLemma
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section
abbrev Poly := Polynomial (Polynomial ℚ)

def dx (p : Poly) := (swap p).natDegree
def dy (p : Poly) := p.natDegree

theorem swap_coeff (p : Poly) (i j : ℕ) :
    ((swap p).coeff i).coeff j = (p.coeff j).coeff i := by
  induction p using Polynomial.induction_on' with
  | add p q a b => simp [a,b]
  | monomial n t =>
    induction t using Polynomial.induction_on' with
    | add p q a b => simp [a,b]
    | monomial m a =>
      rw [swap_monomial_monomial]
      simp only [coeff_monomial]
      split_ifs <;> simp_all [coeff_monomial]

theorem coeff_size (p : Poly) (j : ℕ) : (p.coeff j).natDegree ≤ dx p := by
  apply natDegree_le_iff_coeff_eq_zero.mpr
  intro i h
  rw [← swap_coeff,coeff_eq_zero_of_natDegree_lt h,coeff_zero]

theorem res_size (p q : Poly) (m n : ℕ) :
    (resultant p q m n).natDegree ≤ m*dx q+n*dx p := by
  rw [resultant,Matrix.det_apply']
  apply natDegree_sum_le_of_forall_le
  intro σ _
  apply natDegree_mul_le.trans
  rw [natDegree_intCast,zero_add]
  apply (natDegree_prod_le _ _).trans
  rw [Fin.sum_univ_add]
  apply add_le_add
  · have h (i : Fin m) :
        (sylvester p q m n (σ (Fin.castAdd n i)) (Fin.castAdd n i)).natDegree ≤ dx q := by
      rw [sylvester,Matrix.of_apply,Fin.addCases_left]
      split
      · exact coeff_size _ _
      simp
    simpa using Finset.sum_le_sum (s:=Finset.univ) (fun i _ ↦ h i)
  have h (i : Fin n) :
      (sylvester p q m n (σ (Fin.natAdd m i)) (Fin.natAdd m i)).natDegree ≤ dx p := by
    rw [sylvester,Matrix.of_apply,Fin.addCases_right]
    split
    · exact coeff_size _ _
    simp
  simpa using Finset.sum_le_sum (s:=Finset.univ) (fun i _ ↦ h i)

end
end A366724.Orchid
#print axioms A366724.Orchid.res_size
