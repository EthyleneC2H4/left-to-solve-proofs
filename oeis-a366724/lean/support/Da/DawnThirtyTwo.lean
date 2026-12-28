import Mathlib.Tactic.IntervalCases
import DawnSound
import DawnBatch32
namespace A366724.Dawn
open Code

theorem verified32 : witness 32 ≠ 0 := by
  have h1 : run grid32 32 1=true := interval trial32from1 le_rfl (by decide)
  have e : Complete 32 grid32 := by
    apply rows_done
    intro n h
    interval_cases n
    · exact b32_0
    · exact h1
    · exact b32_2
    · exact b32_3
    · exact b32_4
    · exact b32_5
    · exact b32_6
    · exact b32_7
    · exact b32_8
    · exact b32_9
    · exact b32_10
    · exact b32_11
    · exact b32_12
    · exact b32_13
    · exact b32_14
    · exact b32_15
    · exact b32_16
    · exact b32_17
    · exact b32_18
    · exact b32_19
    · exact b32_20
    · exact b32_21
    · exact b32_22
    · exact b32_23
    · exact b32_24
    · exact b32_25
    · exact b32_26
    · exact b32_27
    · exact b32_28
    · exact b32_29
    · exact b32_30
    · exact b32_31
    · exact b32_32
  apply nonzero e (table_support _ _)
  intro h
  have t := last32
  rw [h,ZMod.val_zero] at t
  exact (by decide : (0:ℕ)≠174) t

theorem level32 :
    ∃ M : ℕ, 18000 ≤ M ∧ ∀ b : Input,
      (M:ℤ)*b.e ≤ b.d → (M:ℤ)*b.e^32 ≤ b.d^31 → False :=
  integral_exclusion (n:=31) verified32

end A366724.Dawn
#print axioms A366724.Dawn.verified32
#print axioms A366724.Dawn.level32
