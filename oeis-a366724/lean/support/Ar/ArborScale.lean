import ArborPair

namespace A366724.Arbor
open Polynomial
noncomputable section

abbrev inc := algebraMap P K

variable {x y : triple P} {m n : ℕ} {c : K}

theorem Frame.unit (s : Frame y n) (h : ∀ i, c.denom ∣ y i) :
    IsUnit c.denom := by
  by_contra w
  obtain ⟨p,ip,d⟩ := WfDvdMonoid.exists_irreducible_factor w c.denom_ne_zero
  exact s.primitive p ip (funext fun i ↦ AdjoinRoot.mk_eq_zero.mpr (d.trans (h i)))

theorem Frame.witness (s : Frame y n) : ∃ i, y i ≠ 0 ∧ (y i).natDegree=n := by
  by_contra! f
  apply s.top
  ext1 i
  by_cases h : y i=0
  · simp [h]
  exact coeff_eq_zero_of_natDegree_lt ((s.height i).lt_of_ne (f i h))

theorem Frame.lower (r : Frame x m) (s : Frame y n) (nz : c ≠ 0)
    (e : ∀ i, inc (x i)=c*inc (y i)) : n ≤ m := by
  have h (i) : x i*c.denom=c.num*y i := by
    apply RatFunc.algebraMap_injective ℚ
    change inc _=inc _
    have k : inc c.num=c*inc c.denom :=
      (div_eq_iff (RatFunc.algebraMap_ne_zero c.denom_ne_zero)).mp c.num_div_denom
    rw [map_mul,map_mul,k,e]
    ring
  have u : IsUnit c.denom := by
    apply s.unit
    intro i
    apply c.isCoprime_num_denom.symm.dvd_of_dvd_mul_left
    rw [← h]
    exact dvd_mul_left _ _
  obtain ⟨i,t,w⟩ := s.witness
  have ix : x i ≠ 0 := by
    intro l
    have g := h i
    rw [l,zero_mul] at g
    exact mul_ne_zero (RatFunc.num_ne_zero nz) t g.symm
  have a := congrArg natDegree (h i)
  rw [natDegree_mul ix c.denom_ne_zero,natDegree_mul (RatFunc.num_ne_zero nz) t,
    natDegree_eq_zero_of_isUnit u,w] at a
  have := r.height i
  omega

theorem Frame.equal (r : Frame x m) (s : Frame y n) (nz : c ≠ 0)
    (e : ∀ i, inc (x i)=c*inc (y i)) : m=n := by
  apply le_antisymm _ (r.lower s nz e)
  apply s.lower r (inv_ne_zero nz)
  intro i
  rw [e,inv_mul_cancel_left₀ nz]

end
end A366724.Arbor
#print axioms A366724.Arbor.Frame.lower
#print axioms A366724.Arbor.Frame.equal
