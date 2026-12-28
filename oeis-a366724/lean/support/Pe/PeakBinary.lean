import PeakBase
import ArkBits
namespace A366724.Peak
open Elm
namespace Binary

abbrev R := ZMod 64

def unitCondition (i j : ℕ) :=
  (i%4=1 ∧ j%4 ≤ 1) ∨ (i%8=2 ∧ j%8=1) ∨ (i%8=4 ∧ j%8=1)

instance (i j : ℕ) : Decidable (unitCondition i j) := by unfold unitCondition;infer_instance

set_option maxHeartbeats 10000000 in
theorem cases64 : ∀ i j : Fin 64, i.val%2=1 ∨ j.val%2=1 →
    (Ark.squares 64).testBit j.val=true →
    (Ark.squares 64).testBit (F (i.val:R) j.val).val=true → unitCondition i.val j.val :=
  by decide +kernel

theorem exists_square {a : ℤ} (e : ∃ y : ℤ, a=y^2) :
    (Ark.squares 64).testBit (a:R).val=true := by
  obtain ⟨t,rfl⟩ := e
  rw [Int.cast_pow,sq,ZMod.val_mul]
  exact Ark.square_bit (by decide) _

theorem units (P : Base) : unitCondition (P.u:R).val (P.v:R).val := by
  have t := cases64 ⟨_,(P.u:R).val_lt⟩ ⟨_,(P.v:R).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at t
  apply t
  · have u := ZMod.val_intCast (n:=64) P.u
    have v := ZMod.val_intCast (n:=64) P.v
    by_contra! h
    have a : (P.u:ZMod 2)=0 :=
      (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (by omega)
    exact P.nonvanish ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (by omega)) a
  · exact exists_square P.square
  have z := exists_square (a:=F P.u P.v) ⟨P.w,P.eqn⟩
  unfold F at z ⊢
  push_cast at z
  exact z

end Binary
end A366724.Peak
#print axioms A366724.Peak.Binary.units
