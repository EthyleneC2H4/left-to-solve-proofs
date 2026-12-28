import KiteBox
import MyrtleSelect

namespace A366724.Kite
open Finset
noncomputable section

open Polynomial Polynomial.Bivariate Orchid

abbrev Grid (d e : ℕ) := Fin (d+1) × Fin (e+1)

def word {d e : ℕ} (j : Grid d e) (c : ℤ) : Poly :=
  monomial j.2.val (monomial j.1.val (c:ℚ))

def sumPoly {d e : ℕ} (f : Grid d e → ℤ) : Poly := ∑ i, word i (f i)

variable {d e : ℕ}

theorem limits (f : Grid d e → ℤ) : dx (sumPoly f) ≤ d ∧ dy (sumPoly f) ≤ e := by
  unfold dx dy sumPoly
  rw [map_sum]
  constructor
  · apply natDegree_sum_le_of_forall_le
    intro j _
    rw [word,swap_monomial_monomial]
    exact (natDegree_monomial_le _).trans (Nat.le_of_lt_succ j.1.isLt)
  apply natDegree_sum_le_of_forall_le
  intro j _
  exact (natDegree_monomial_le _).trans (Nat.le_of_lt_succ j.2.isLt)

theorem symbol (f : Grid d e → ℤ) (i : Grid d e) :
    ((sumPoly f).coeff i.2.val).coeff i.1.val=f i := by
  simp only [sumPoly,finsetSum_coeff]
  rw [Finset.sum_eq_single i]
  · simp [word]
  · intro j _ n
    by_cases k : i.2.val=j.2.val
    · have l : j.1.val ≠ i.1.val := fun h ↦ n (Prod.ext (Fin.ext h) (Fin.ext k.symm))
      simp [word,coeff_monomial,k,l]
    simp [word,coeff_monomial,Ne.symm k]
  simp

theorem present (f : Grid d e → ℤ) (n : f ≠ 0) : sumPoly f ≠ 0 := by
  intro v
  apply n
  ext i
  have h := symbol f i
  rw [v,coeff_zero,coeff_zero] at h
  exact_mod_cast h.symm

theorem entries (f : Grid d e → ℤ) {H : ℕ} (b : ∀ i, |f i| ≤ H) :
    Myrtle.integral (sumPoly f) ∧ Myrtle.box (sumPoly f) H := by
  have c (i j : ℕ) : ∃ t : ℤ, |t| ≤ H ∧ ((sumPoly f).coeff j).coeff i=t := by
    rcases le_or_gt i d with h|h
    · rcases le_or_gt j e with l|l
      · let u : Grid d e := (⟨i,by omega⟩,⟨j,by omega⟩)
        exact ⟨f u,b u,symbol f u⟩
      exact ⟨0,by simp,by rw [coeff_eq_zero_of_natDegree_lt ((limits f).2.trans_lt l)];simp⟩
    have t := (coeff_size (sumPoly f) j).trans (limits f).1
    exact ⟨0,by simp,by rw [coeff_eq_zero_of_natDegree_lt (t.trans_lt h)];simp⟩
  constructor
  · intro i j
    obtain ⟨t,_,q⟩ := c i j
    exact ⟨t,q⟩
  intro i j
  obtain ⟨t,u,q⟩ := c i j
  rw [q,map_intCast,Complex.norm_intCast]
  exact_mod_cast u

end
end A366724.Kite
#print axioms A366724.Kite.limits
#print axioms A366724.Kite.symbol
#print axioms A366724.Kite.present
#print axioms A366724.Kite.entries

