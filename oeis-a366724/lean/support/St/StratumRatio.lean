import StratumShell

/-! From a weighted norm and a small-branch degree bound to a monic leading row. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

variable {c : Chords} {m : ℕ} {p : Pair V} {f : U}
def divB (c : Chords) (m : ℕ) := 1568*c.startB (m+2)

theorem divB_ne (c : Chords) (m : ℕ) : divB c m ≠ 0 :=
  mul_ne_zero (by decide) (c.start_ne (by omega))

theorem exists_row (s : Shell m p (c.top (m+2))) (z : (liftAt 1 (p.norm L K)).natDegree ≤ m+4) :
    ∃ f : U, Row c m p f := by
  let g := (liftAt 1 (p.norm L K)).coeff (m+4)
  refine ⟨C ((divB c m)⁻¹)*g,smallRow s ⟨z,?_⟩⟩
  have e : 1568*C (c.startB (m+2))=C (divB c m) := by rw [divB,map_mul,map_ofNat]
  rw [e,← mul_assoc,← map_mul,mul_inv_cancel₀ (divB_ne _ _),map_one,one_mul]

theorem norm_zero (h : p.a.coeff 0=0) : (p.norm L K).coeff 0=0 := by
  simp [Pair.norm,K,h,pow_two]

theorem Row.coeff (h : Row c m p f) (i : ℕ) :
    divB c m * f.coeff i = ((liftAt 2 (p.norm L K)).coeff (m+4+i)).coeff i := by
  rw [← lift_shift, h.norm.atK,← coeff_C_mul,divB,map_mul,map_ofNat]

theorem Row.lead (s : Shell m p (c.top (m+2))) (z : p.a.coeff 0=0) (h : Row c m p f) :
    Layer f (m+2) 1 ∧ f.coeff 0=0 := by
  have a := s.norm
  obtain ⟨w,_,e,r⟩ := c.norm_ratio (i:=m+1) (by omega)
  refine ⟨⟨?_,?_⟩,?_⟩
  · rw [natDegree_le_iff_coeff_eq_zero]
    intro k l
    apply mul_left_cancel₀ (divB_ne c m)
    rw [h.coeff,coeff_eq_zero_of_natDegree_lt (a.le.trans_lt (by omega : 2*(m+3)<m+4+k)),
        coeff_zero,mul_zero]
  · apply mul_left_cancel₀ (divB_ne c m)
    rw [h.coeff,show m+4+(m+2)=2*(m+3) by omega,a.atK,e,mul_one,
        mul_sub,mul_assoc,← pow_succ,coeff_sub,coeff_C_mul_X_pow,
        coeff_mul_C,coeff_C_mul_X_pow,if_neg (by omega),if_pos rfl]
    simpa [divB] using r
  apply mul_left_cancel₀ (divB_ne c m)
  rw [h.coeff,lift_coeff,norm_zero z,coeff_zero,mul_zero,ite_self,mul_zero]

end
end A366724.Horizon
#print axioms A366724.Horizon.Row.lead
