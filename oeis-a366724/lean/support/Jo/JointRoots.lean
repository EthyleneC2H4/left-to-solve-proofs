import JointNorm
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.FieldTheory.Finite.Basic

namespace A366724.Joint
open Polynomial
variable {p n r : ℕ} [Fact p.Prime]

def catalog (L : List (ZMod p)) := L ≠ [] ∧ L.Nodup ∧ ∀ a ∈ L, a^L.length=1
instance (L : List (ZMod p)) : Decidable (catalog L) := by unfold catalog;infer_instance

theorem roots {L : List (ZMod p)} (q : catalog L) {x : ZMod p} (e : x^L.length=1) : x ∈ L := by
  have h := List.length_pos_iff.mpr q.1
  have u : L.toFinset ⊆ (nthRoots L.length (1:ZMod p)).toFinset := by
    intro a ha
    exact Multiset.mem_toFinset.mpr ((mem_nthRoots h).mpr (q.2.2 a (List.mem_toFinset.mp ha)))
  have v := Finset.eq_of_subset_of_card_le u (by
    rw [List.toFinset_card_of_nodup q.2.1]
    exact (Multiset.toFinset_card_le _).trans (card_nthRoots _ _))
  exact List.mem_toFinset.mp (v.symm ▸ Multiset.mem_toFinset.mpr ((mem_nthRoots h).mpr e))

theorem member {L : List (ZMod p)} (q : catalog L) (s : p-1 ∣ n*L.length)
    (a : ZMod p) : a^n ∈ 0::L := by
  by_cases y : a=0
  · by_cases h : n=0
    · apply List.mem_cons_of_mem
      rw [h,pow_zero]
      exact roots q (one_pow _)
    simp [y,h]
  apply List.mem_cons_of_mem
  obtain ⟨d,e⟩ := s
  apply roots q
  rw [← pow_mul,e,pow_mul,ZMod.pow_card_sub_one_eq_one y,one_pow]

def Model (n r : ℕ) : Prop :=
  ∃ a b : ℕ, relation ((r:ℤ)*a^n) ((↑(48/r):ℤ)*b^n)=0

def rejects (p : ℕ) (L : List (ZMod p)) (r : ℕ) :=
  (0::L).all (fun a ↦ (0::L).all
    (fun b ↦ decide (relation (r*a) (((48/r:ℕ):ZMod p)*b) ≠ 0)))

theorem kill {L : List (ZMod p)} (q : catalog L) (s : p-1 ∣ n*L.length)
    (h : rejects p L r=true) : ¬Model n r := by
  rintro ⟨a,b,e⟩
  have f := congrArg (Int.castRingHom (ZMod p)) e
  unfold relation resultant at f
  simp only [map_pow,map_add,map_mul,map_sub,map_ofNat,map_zero,
    Int.coe_castRingHom,Int.cast_natCast] at f
  have y := List.all_eq_true.mp h _ (member q s (a:ZMod p))
  have z := List.all_eq_true.mp y _ (member q s (b:ZMod p))
  exact of_decide_eq_true z f

end A366724.Joint
#print axioms A366724.Joint.kill
