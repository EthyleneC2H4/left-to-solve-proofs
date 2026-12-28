import MapleMother
import CedarFinal

namespace A366724.Cedar
open Fork OMA.R_oeis_a366724_R2

def short := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 →
    (u ≠ 5 ∨ v ≠ 2) → (u ≠ 3 ∨ v ≠ 1) → Timber.live u v → ∀ a g : ℕ,
    Fork.large a u v g → 2^4096 ≤ g → Thorn.result a u v g → ¬AP a u v g

theorem short_iff : Thorn.short ↔ short := by
  constructor
  · intro h u v f w b c _ q
    exact h u v f w b c q
  intro h u v f w b c q a g l z t m
  by_cases r : u=3 ∧ v=1
  · obtain ⟨rfl,rfl⟩ := r
    exact four_three a g (Fork.here f l).gp.ne' m
  exact h u v f w b c (by omega) q a g l z t m

theorem h2 : H2 ↔ short ∧ Thorn.long := Thorn.h2.trans (and_congr short_iff Iff.rfl)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ Maple.remains ∧ (short ∧ Thorn.long) ∧ Vine.late :=
  Maple.mother.trans (and_congr Iff.rfl (and_congr (and_congr short_iff Iff.rfl) Iff.rfl))

end A366724.Cedar
#check @A366724.Cedar.mother
#print axioms A366724.Cedar.short_iff
#print axioms A366724.Cedar.h2
#print axioms A366724.Cedar.mother
