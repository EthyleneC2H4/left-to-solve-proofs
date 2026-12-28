import MyrtleFlat
import OrchidBidegree

namespace A366724.Myrtle
open Polynomial Polynomial.Bivariate
noncomputable section
open Orchid IsLocalization

theorem resolve {p : Polynomial ℚ} (h : p ≠ 0) :
    ∃ (c : ℚ) (t : Polynomial ℤ), c ≠ 0 ∧ t.IsPrimitive ∧ t.map place=C c*p := by
  let b := integerNormalization (nonZeroDivisors ℤ) p
  obtain ⟨d,e,a⟩ := integerNormalization_spec (nonZeroDivisors ℤ) p
  have i : b ≠ 0 := by
    intro n
    have z : d • p=0 := by rw [← a];change b.map place=0;rw [n,Polynomial.map_zero]
    exact (smul_ne_zero (nonZeroDivisors.ne_zero e) h) z
  have j : place b.content ≠ 0 := by
    rw [is_int,Int.cast_ne_zero,Ne,content_eq_zero_iff]
    exact i
  have k : place d ≠ 0 := by
    rw [is_int,Int.cast_ne_zero]
    exact nonZeroDivisors.ne_zero e
  have v : b.map place=C (place d)*p := by
    rw [Algebra.smul_def,Polynomial.algebraMap_apply] at a
    exact a
  refine ⟨(place b.content)⁻¹*place d,b.primPart,mul_ne_zero (inv_ne_zero j) k,
    b.isPrimitive_primPart,?_⟩
  have z : C (place b.content)*b.primPart.map place=C (place d)*p := by
    conv_lhs => rw [← Polynomial.map_C,← Polynomial.map_mul,← b.eq_C_content_mul_primPart]
    exact v
  rw [map_mul,mul_assoc,← z,← mul_assoc,← map_mul,inv_mul_cancel₀ j,map_one,one_mul]

theorem divide (a b : Polynomial ℚ) (h : a ≠ 0) (k : a*b ∈ lifts place) :
    ∃ c : ℚ, c ≠ 0 ∧ C c*a ∈ lifts place ∧ C c⁻¹*b ∈ lifts place := by
  obtain ⟨c,t,n,u,e⟩ := resolve h
  refine ⟨c,n,(mem_lifts _).mpr ⟨t,e⟩,?_⟩
  apply u.map_mul_mem_lifts_iff.mp
  rw [show t.map (algebraMap ℤ ℚ)=C c*a from e,mul_mul_mul_comm,← map_mul,
    mul_inv_cancel₀ n,map_one,one_mul]
  exact k

def rescale (c : ℚ) (p : Poly) := C (C c)*p

theorem rescale_mul {c : ℚ} (h : c ≠ 0) (p q : Poly) :
    rescale c p * rescale c⁻¹ q = p*q := by
  unfold rescale
  rw [mul_mul_mul_comm,← map_mul,← map_mul,mul_inv_cancel₀ h,map_one,map_one,one_mul]

theorem support_x (c : ℚ) (p : Poly) : dx (rescale c p) ≤ dx p := by
  unfold dx rescale
  rw [map_mul,swap_C_C]
  exact natDegree_C_mul_le _ _

theorem flattened (c : ℚ) (d : ℕ) (p : Poly) :
    flat d (rescale c p)=C c*flat d p := by
  rw [rescale,map_mul]
  have e : flat d (C (C c))=C c := eval_C
  rw [e]

theorem integer_factor (p q : Poly) (n : p ≠ 0) (h : integral (p*q)) :
    ∃ c : ℚ, c ≠ 0 ∧ integral (rescale c p) ∧ integral (rescale c⁻¹ q) := by
  let d := dx p+dx q+1
  have a : dx p < d := by unfold d;omega
  have b : dx q < d := by unfold d;omega
  have z : dx (p*q) < d := Nat.lt_succ_of_le (Orchid.dx_mul_le p q)
  have k := (convert_flat z).mpr h
  rw [map_mul] at k
  obtain ⟨c,u,v,w⟩ := divide _ _ (flat_ne a n) k
  exact ⟨c,u,(convert_flat ((support_x c p).trans_lt a)).mp (by rwa [flattened]),
    (convert_flat ((support_x c⁻¹ q).trans_lt b)).mp (by rwa [flattened])⟩

end
end A366724.Myrtle
#print axioms A366724.Myrtle.resolve
#print axioms A366724.Myrtle.divide
#print axioms A366724.Myrtle.integer_factor
