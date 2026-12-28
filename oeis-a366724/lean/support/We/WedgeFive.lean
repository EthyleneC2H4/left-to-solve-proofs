import Mathlib.Data.Nat.Factorization.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Squarefree.Basic
import Mathlib.Data.Nat.Squarefree
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
namespace A366724.Wedge
open Finset

theorem first_two {ι : Type} [DecidableEq ι] (s : Finset ι) (v : ι → ℕ)
    (size : 2 ≤ s.card) {a b : ℕ}
    (pair : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → v i + v j ≤ a)
    (three : ∀ i ∈ s, ∀ j ∈ s, ∀ k ∈ s, i ≠ j → i ≠ k → j ≠ k →
      2*min (min (v i) (v j)) (v k) ≤ b) :
    2*(∑ i ∈ s, v i) ≤ 2*a+(s.card-2)*b := by
  obtain ⟨i,hi,t⟩ := s.exists_max_image v (card_pos.mp (by omega))
  have g := card_erase_of_mem hi
  obtain ⟨j,hj,u⟩ := (s.erase i).exists_max_image v (card_pos.mp (by omega))
  have jv := mem_erase.mp hj
  have r := pair i hi j jv.2 jv.1.symm
  let q := (s.erase i).erase j
  have eq : q.card=s.card-2 := by unfold q;rw [card_erase_of_mem hj,g];omega
  have bnd : ∀ k ∈ q, 2*v k ≤ b := by
    intro k e
    obtain ⟨kj,vk⟩ := mem_erase.mp e
    obtain ⟨ki,ks⟩ := mem_erase.mp vk
    have w := three i hi j jv.2 k ks jv.1.symm ki.symm kj.symm
    rwa [min_eq_right (t j jv.2),min_eq_right (u k vk)] at w
  have bound := sum_le_card_nsmul q (fun k ↦ 2*v k) b bnd
  rw [← mul_sum,eq,smul_eq_mul] at bound
  rw [← add_sum_erase s v hi,← add_sum_erase (s.erase i) v hj]
  unfold q at bound
  omega

theorem determinant {ι : Type} [DecidableEq ι] (s : Finset ι) (d : ι → ℕ)
    (size : 2 ≤ s.card) (nz : ∀ i ∈ s, d i ≠ 0) {a b : ℕ}
    (pair : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → d i*d j ∣ a)
    (three : ∀ i ∈ s, ∀ j ∈ s, ∀ k ∈ s, i ≠ j → i ≠ k → j ≠ k →
      (Nat.gcd (Nat.gcd (d i) (d j)) (d k))^2 ∣ b)
    (an : a ≠ 0) (bn : b ≠ 0) :
    (∏ i ∈ s,d i)^2 ∣ a^2*b^(s.card-2) := by
  have pos := prod_ne_zero_iff.mpr nz
  apply (Nat.factorization_le_iff_dvd (pow_ne_zero _ pos)
    (mul_ne_zero (pow_ne_zero _ an) (pow_ne_zero _ bn))).mp
  intro p
  simp only [Nat.factorization_mul (pow_ne_zero _ an) (pow_ne_zero _ bn),
    Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul,Finsupp.add_apply,
    Nat.factorization_prod_apply nz]
  apply first_two s (fun i ↦ (d i).factorization p) size
  · intro i hi j hj n
    have r := ((Nat.factorization_le_iff_dvd (mul_ne_zero (nz i hi) (nz j hj)) an).mpr
      (pair i hi j hj n)) p
    rwa [Nat.factorization_mul (nz i hi) (nz j hj),Finsupp.add_apply] at r
  intro i hi j hj k hk m n u
  have c : Nat.gcd (d i) (d j) ≠ 0 := (Nat.gcd_pos_of_pos_left _ (Nat.pos_of_ne_zero (nz i hi))).ne'
  have l := Nat.gcd_pos_of_pos_left (d k) (Nat.pos_of_ne_zero c)
  have t := ((Nat.factorization_le_iff_dvd (pow_ne_zero 2 l.ne') bn).mpr
    (three i hi j hj k hk m n u)) p
  rw [Nat.factorization_pow,Nat.factorization_gcd c (nz k hk),
    Nat.factorization_gcd (nz i hi) (nz j hj),Finsupp.smul_apply,smul_eq_mul,
    Finsupp.inf_apply,Finsupp.inf_apply] at t
  exact t

end A366724.Wedge
#print axioms A366724.Wedge.determinant
