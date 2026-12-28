import OrchidSize
import Mathlib.RingTheory.Localization.FractionRing

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section

theorem res_ne {p q : Poly} (ip : Irreducible p) (hs : 0 < dy p)
    (h : ¬p ∣ q) : resultant p q ≠ 0 := by
  let K := FractionRing (Polynomial ℚ)
  let φ := algebraMap (Polynomial ℚ) K
  have inj : Function.Injective φ := IsFractionRing.injective _ _
  have pr := ip.isPrimitive (ne_of_gt hs)
  have u : Irreducible (p.map φ) :=
    (pr.irreducible_iff_irreducible_map_fraction_map (K:=K)).mp ip
  have v : ¬p.map φ ∣ q.map φ := fun e ↦ h (pr.dvd_of_fraction_map_dvd_fraction_map e)
  have k := resultant_ne_zero (p.map φ) (q.map φ) (u.coprime_iff_not_dvd.mpr v)
  rw [natDegree_map_eq_of_injective inj,natDegree_map_eq_of_injective inj,
    resultant_map_map] at k
  exact fun e ↦ k (by rw [e,map_zero])

theorem remove_y {p q : Poly} (ip : Irreducible p) (hs : 0 < dy p)
    (h : ¬p ∣ q) :
    ∃ r : Polynomial ℚ, r ≠ 0 ∧ r.natDegree ≤ dy p*dx q+dy q*dx p ∧
      ∃ a b : Poly, C r=p*a+q*b := by
  obtain ⟨a,b,_,_,e⟩ := exists_mul_add_mul_eq_C_resultant p q le_rfl le_rfl (Or.inl hs.ne')
  exact ⟨_,res_ne ip hs h,res_size p q _ _,a,b,e.symm⟩

end
end A366724.Orchid
#print axioms A366724.Orchid.remove_y
