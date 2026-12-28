import RindChar

namespace A366724.Rind
open Finset
noncomputable section

open Polynomial

theorem below {p : Polynomial ℤ} {H t : ℝ} (m : p.natDegree ≤ 6)
    (k : ∀ n : ℕ, |(p.coeff n:ℝ)| ≤ H) (u : |t| ≤ 1) :
    |(p.map (Int.castRingHom ℝ)).eval t| ≤ 7*H := by
  have j : 0 ≤ H := (abs_nonneg _).trans (k 0)
  rw [eval_map,eval₂_eq_sum]
  unfold Polynomial.sum
  apply (abs_sum_le_sum_abs _ _).trans
  have h (i : ℕ) : |Int.castRingHom ℝ (p.coeff i)*t^i| ≤ H := by
    rw [abs_mul,abs_pow,Int.coe_castRingHom]
    exact (mul_le_of_le_one_right (abs_nonneg _) (pow_le_one₀ (abs_nonneg _) u)).trans (k _)
  apply (sum_le_card_nsmul p.support _ H (fun i _ ↦ h i)).trans
  rw [nsmul_eq_mul]
  apply mul_le_mul_of_nonneg_right _ j
  have r := card_le_card (supp_subset_range_natDegree_succ (p:=p))
  rw [card_range] at r
  exact_mod_cast (show p.support.card ≤ 7 by omega)

theorem away_from_zero {p : Polynomial ℤ} {H t : ℝ} (pn : p ≠ 0) (m : p.natDegree ≤ 6)
    (k : ∀ n : ℕ, |(p.coeff n:ℝ)| ≤ H) (u : |t| ≤ 1) (n : t ≠ 0)
    (e : (p.map (Int.castRingHom ℝ)).eval t=0) : 1 ≤ |t| * (7*H) := by
  obtain ⟨q,s,v⟩ := p.exists_eq_pow_rootMultiplicity_mul_and_not_dvd pn 0
  rw [map_zero,sub_zero] at s v
  let r := rootMultiplicity 0 p
  have q₀ : q.coeff 0 ≠ 0 := by
    intro w
    apply v
    exact X_dvd_iff.mpr w
  have g : (q.map (Int.castRingHom ℝ)).eval t=0 := by
    rw [s,Polynomial.map_mul,Polynomial.map_pow,Polynomial.map_X,eval_mul,eval_pow,
      eval_X] at e
    exact (mul_eq_zero.mp e).resolve_left (pow_ne_zero _ n)
  have l : 1 ≤ |(q.coeff 0:ℝ)| := by
    exact_mod_cast (show (1:ℤ) ≤ |q.coeff 0| from Int.add_one_le_iff.mpr (abs_pos.mpr q₀))
  have d := (natDegree_le_of_dvd (show q ∣ p by rw [s];exact dvd_mul_left _ _) pn).trans m
  have b (i : ℕ) : |(q.divX.coeff i:ℝ)| ≤ H := by
    have h := k (i+1+r)
    have y : p=X^r*q := s
    conv_lhs at h => rw [y,coeff_X_pow_mul]
    rwa [coeff_divX]
  have f := below (natDegree_divX_le.trans d) b u
  have a := congrArg (fun p : Polynomial ℤ ↦ (p.map (Int.castRingHom ℝ)).eval t)
    (X_mul_divX_add q)
  simp only [Polynomial.map_add,Polynomial.map_mul,Polynomial.map_X,Polynomial.map_C,
    eval_add,eval_mul,eval_X,eval_C,Int.coe_castRingHom,g] at a
  have j : |t| * |(q.divX.map (Int.castRingHom ℝ)).eval t| = |(q.coeff 0:ℝ)| := by
    rw [← abs_mul,eq_neg_of_add_eq_zero_left a,abs_neg]
  rw [← j] at l
  exact l.trans (mul_le_mul_of_nonneg_left f (abs_nonneg t))

theorem Cost.gap {z : Basis} {H t : ℝ} (f : z 0=1) (s : 1 ≤ H)
    (h : Cost z t H) (n : t ≠ 0) : 1 ≤ |t| * (2^25*H^6) := by
  have r : 0 < H := zero_lt_one.trans_le s
  by_cases l : |t| ≤ 1
  case neg =>
    exact one_le_mul_of_one_le_of_one_le (not_le.mp l).le
      (one_le_mul_of_one_le_of_one_le (by norm_num) (one_le_pow₀ s))
  obtain ⟨M,b,v⟩ := h.eigen f
  have u := characteristic_bound s M b
  have m : M.charpoly.natDegree ≤ 6 := by simp
  have d (i : ℕ) : |(M.charpoly.coeff i:ℝ)| ≤ (2:ℝ)^6*(720*(2*H)^6) := by
    have a := Myrtle.size_coeff i (M.charpoly.map (Int.castRingHom ℂ))
    rw [coeff_map,Int.coe_castRingHom,Complex.norm_intCast] at a
    exact a.trans (mul_le_mul (pow_le_pow_right₀ (by norm_num) (natDegree_map_le.trans m))
      u (mahlerMeasure_nonneg _) (by norm_num))
  apply (away_from_zero M.charpoly_monic.ne_zero m d l n v).trans
  apply mul_le_mul_of_nonneg_left _ (abs_nonneg _)
  linarith only [show 0 ≤ H^6 by positivity]

end
end A366724.Rind
#print axioms A366724.Rind.below
#print axioms A366724.Rind.away_from_zero
#print axioms A366724.Rind.Cost.gap
