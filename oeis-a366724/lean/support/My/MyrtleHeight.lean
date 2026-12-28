import MyrtleBox

namespace A366724.Myrtle
open Polynomial Polynomial.Bivariate
noncomputable section
open Orchid

def size (p : Poly) (U : ℝ) := 2^(dx p+dy p)*((dy p+1:ℝ)*((dx p+1:ℝ)*U))

theorem nontrivial {p : Poly} (h : p ≠ 0) (m : integral p) :
    ∃ k, 1 ≤ ((p.coeff k).map embed).mahlerMeasure := by
  classical
  have e : ∃ k, p.coeff k ≠ 0 := by
    by_contra! w
    exact h (by ext1 k;rw [w,coeff_zero])
  obtain ⟨k,n⟩ := e
  refine ⟨k,one_le_mahlerMeasure_of_one_le_norm_leadingCoeff ?_⟩
  have j := leadingCoeff_ne_zero.mpr n
  obtain ⟨b,l⟩ := m (p.coeff k).natDegree k
  change (p.coeff k).leadingCoeff = (b:ℚ) at l
  have f : b ≠ 0 := by intro p;rw [p,Int.cast_zero] at l;exact j l
  rw [← coeff_natDegree,natDegree_map_eq_of_injective embed.injective,coeff_map,
    coeff_natDegree,l,map_intCast,Complex.norm_intCast]
  exact_mod_cast (show (1:ℤ) ≤ |b| from Int.add_one_le_iff.mpr (abs_pos.mpr f))

theorem factor_height {p q : Poly} {U : ℝ} (n : p*q ≠ 0) (m : integral q)
    (u : 1 ≤ U) (h : box (p*q) U) : box p (size (p*q) U) := by
  obtain ⟨k,j⟩ := nontrivial (right_ne_zero_of_mul n) m
  have hu : 0 < U := zero_lt_one.trans_le u
  let b : ℝ := 2^dy (p*q)*((dy (p*q)+1:ℝ)*((dx (p*q)+1:ℝ)*U))
  have b₀ : 1 ≤ b := one_le_mul_of_one_le_of_one_le (one_le_pow₀ (by norm_num))
    (one_le_mul_of_one_le_of_one_le (by simp) (one_le_mul_of_one_le_of_one_le (by simp) u))
  intro i r
  have l : ((p.coeff r).map embed * (q.coeff k).map embed).mahlerMeasure ≤ b := by
    apply circle b₀
    intro z e
    rw [← Polynomial.map_mul,eval_map]
    exact first_step n hu.le h _ _ e
  have w := size_coeff i ((p.coeff r).map embed)
  rw [coeff_map] at w
  have e := coeff_size p r
  have t : ((p.coeff r).map embed).natDegree ≤ dx (p*q) :=
    natDegree_map_le.trans (e.trans (by rw [(factors n).1];omega))
  rw [mahlerMeasure_mul] at l
  have s := le_mul_of_one_le_right (mahlerMeasure_nonneg _) j |>.trans l
  apply w.trans
  refine le_trans (b:=2^dx (p*q)*b)
    (mul_le_mul (pow_le_pow_right₀ (by norm_num) t) s (mahlerMeasure_nonneg _)
      (by positivity)) ?_
  rw [size,pow_add]
  unfold b
  exact le_of_eq (by ring)

end
end A366724.Myrtle
#print axioms A366724.Myrtle.nontrivial
#print axioms A366724.Myrtle.factor_height

