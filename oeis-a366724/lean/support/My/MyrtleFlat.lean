import MyrtleHeight

namespace A366724.Myrtle
open Polynomial Polynomial.Bivariate
noncomputable section
open Orchid

def flat (d : ℕ) : Poly →+* Polynomial ℚ := evalRingHom (X^d)

theorem flat_coeff {p : Poly} {d i : ℕ} (s : dx p < d) (l : i < d) (j : ℕ) :
    (flat d p).coeff (i+d*j)=(p.coeff j).coeff i := by
  change (p.eval (X^d)).coeff _=_
  rw [eval_eq_sum]
  unfold Polynomial.sum
  simp only [finsetSum_coeff]
  rw [Finset.sum_eq_single j]
  · rw [← pow_mul,coeff_mul_X_pow]
  · intro k _ e
    have m := (coeff_size p k).trans_lt s
    rw [← pow_mul,coeff_mul_X_pow']
    rcases lt_or_gt_of_ne e with r|r
    · have h : d*k+d ≤ d*j := by
        rw [← Nat.mul_succ]
        exact Nat.mul_le_mul_left _ r
      rw [if_pos (by omega)]
      exact coeff_eq_zero_of_natDegree_lt (by omega)
    have h : d*j+d ≤ d*k := by
      rw [← Nat.mul_succ]
      exact Nat.mul_le_mul_left _ r
    rw [if_neg (by omega)]
  intro e
  rw [notMem_support_iff.mp e,zero_mul,coeff_zero]

theorem flat_ne {p : Poly} {d : ℕ} (s : dx p < d) (h : p ≠ 0) : flat d p ≠ 0 := by
  intro z
  apply h
  ext j i
  rcases lt_or_ge i d with l|l
  · rw [← flat_coeff s l j,z]
    simp
  rw [coeff_eq_zero_of_natDegree_lt (((coeff_size p j).trans_lt s).trans_le l)]
  simp

abbrev place := algebraMap ℤ ℚ

theorem is_int (a : ℤ) : place a=(a:ℚ) := by simp [place]

theorem convert_flat {p : Poly} {d : ℕ} (s : dx p < d) :
    flat d p ∈ lifts place ↔ integral p := by
  rw [lifts_iff_coeff_lifts]
  constructor
  · intro h i j
    rcases lt_or_ge i d with l|l
    · obtain ⟨a,v⟩ := h (i+d*j)
      rw [flat_coeff s l j,is_int] at v
      exact ⟨a,v.symm⟩
    exact ⟨0,by rw [coeff_eq_zero_of_natDegree_lt (((coeff_size p j).trans_lt s).trans_le l),
      Int.cast_zero]⟩
  intro h i
  obtain ⟨a,r⟩ := h (i%d) (i/d)
  refine ⟨a,?_⟩
  rw [is_int,← r,← flat_coeff s (Nat.mod_lt _ (by omega)),Nat.mod_add_div]

end
end A366724.Myrtle
#print axioms A366724.Myrtle.flat_coeff
#print axioms A366724.Myrtle.convert_flat
