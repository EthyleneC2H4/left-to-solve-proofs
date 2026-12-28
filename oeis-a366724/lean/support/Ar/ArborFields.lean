import ArborSquare
import Mathlib.FieldTheory.IntermediateField.Algebraic

namespace A366724.Arbor
open Polynomial
noncomputable section

open IntermediateField

variable {L : Type} [Field L] [Algebra ℚ L] {x y : L}

theorem join_rank (co : (Module.finrank ℚ⟮x⟯ L).Coprime (Module.finrank ℚ⟮y⟯ L)) :
    Module.finrank ℚ⟮x⟯ (↥(↥ℚ⟮x⟯)⟮y⟯)=Module.finrank ℚ⟮x⟯ L := by
  let A := ℚ⟮x⟯
  let B := (↥A)⟮y⟯
  have e := Module.finrank_mul_finrank A B L
  have u : Module.finrank B L ∣ Module.finrank A L :=
    ⟨Module.finrank A B,by rw [mul_comm];exact e.symm⟩
  have v : Module.finrank B L ∣ Module.finrank ℚ⟮y⟯ L := by
    have l : ℚ⟮y⟯ ≤ B.restrictScalars ℚ :=
      adjoin_simple_le_iff.mpr (mem_adjoin_simple_self (↥A) y)
    let φ : ℚ⟮y⟯ →+* B := {
      toFun := fun t ↦ ⟨t.val,show t.val ∈ B from l t.property⟩
      map_one' := rfl
      map_zero' := rfl
      map_add' := fun _ _ ↦ rfl
      map_mul' := fun _ _ ↦ rfl }
    let _ := φ.toAlgebra
    have : IsScalarTower ℚ⟮y⟯ B L := IsScalarTower.of_algebraMap_eq fun _ ↦ rfl
    exact Module.finrank_dvd_finrank_left ℚ⟮y⟯ B L
  have k : Module.finrank B L=1 := Nat.eq_one_of_dvd_one
    (by rw [← co.gcd_eq_one];exact Nat.dvd_gcd u v)
  rw [k,mul_one] at e
  exact e

theorem relation_degree (co : (Module.finrank ℚ⟮x⟯ L).Coprime (Module.finrank ℚ⟮y⟯ L))
    (tr : Transcendental ℚ x) {p : P[X]} (n : p ≠ 0)
    (r : aevalAeval x y p=0) : Module.finrank ℚ⟮x⟯ L ≤ p.natDegree := by
  let A := ℚ⟮x⟯
  let z : A := ⟨x,mem_adjoin_simple_self ℚ x⟩
  let φ : P →+* A := (aeval z).toRingHom
  have lift (q : P) : algebraMap A L (φ q)=aeval x q := by
    change (algebraMap A L) ((aeval z) q)=_
    exact (aeval_algebraMap_apply L z q).symm
  have inj : Function.Injective φ := by
    intro q t e
    apply transcendental_iff_injective.mp tr
    rw [← lift,← lift,e]
  have h : aeval y (p.map φ)=0 := by
    rw [← r]
    clear n r
    induction p using Polynomial.induction_on' with
    | add a b h k => simp only [Polynomial.map_add,map_add,h,k]
    | monomial n a =>
      simp only [← C_mul_X_pow_eq_monomial,map_mul,Polynomial.map_mul,Polynomial.map_C,
        Polynomial.map_pow,Polynomial.map_X,map_pow,aeval_C,aeval_X,aevalAeval_C,aevalAeval_Y,lift]
  have u : p.map φ ≠ 0 := by
    intro w
    exact n (Polynomial.map_injective φ inj (by rw [w,Polynomial.map_zero]))
  have al : IsAlgebraic A y := ⟨_,u,h⟩
  have k := natDegree_le_of_dvd (minpoly.dvd A y h) u
  rw [natDegree_map_eq_of_injective inj] at k
  rw [← join_rank co,adjoin.finrank al.isIntegral]
  exact k

end
end A366724.Arbor
#print axioms A366724.Arbor.join_rank
#print axioms A366724.Arbor.relation_degree
