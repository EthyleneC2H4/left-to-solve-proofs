import LumenMother
import PollenFinal

namespace A366724.Pollen
open Fork OMA.R_oeis_a366724_R2

def short := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 →
    (u ≠ 5 ∨ v ≠ 2) → (u ≠ 3 ∨ v ≠ 1) → (u ≠ 3 ∨ v ≠ 2) → (u ≠ 2 ∨ v ≠ 1) → Timber.live u v → ∀ a g : ℕ,
    Fork.large a u v g → 2^4096 ≤ g → Thorn.result a u v g → ¬AP a u v g

theorem short_iff : Lumen.short ↔ short := by
  constructor
  · intro h u v f w b c r d _ q
    exact h u v f w b c r d q
  intro h u v f w b c r d q a g l z t m
  by_cases s : u=2 ∧ v=1
  · obtain ⟨rfl,rfl⟩ := s
    exact three_two (by exact_mod_cast l.1 : (0:ℤ)<a) (Fork.here f l).gp m
  exact h u v f w b c r d (by omega) q a g l z t m

theorem h2 : H2 ↔ short ∧ Thorn.long := Lumen.h2.trans (and_congr short_iff Iff.rfl)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Maple.remains ∧ (short ∧ Thorn.long) ∧ Elmwood.late :=
  Lumen.mother.trans (and_congr Iff.rfl (and_congr (and_congr short_iff Iff.rfl) Iff.rfl))

end A366724.Pollen
#check @A366724.Pollen.mother
#print axioms A366724.Pollen.short_iff
#print axioms A366724.Pollen.h2
#print axioms A366724.Pollen.mother
