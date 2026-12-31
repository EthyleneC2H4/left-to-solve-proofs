import SweetgumMother
import DuneFinal

namespace A366724.Dune
open Fork OMA.R_oeis_a366724_R2

def short_range := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 →
    (u ≠ 5 ∨ v ≠ 2) → (u ≠ 3 ∨ v ≠ 1) → (u ≠ 3 ∨ v ≠ 2) → (u ≠ 2 ∨ v ≠ 1) → (u ≠ 2 ∨ v ≠ 5) → Timber.live u v → ∀ a g : ℕ,
    Fork.large a u v g → 2^4096 ≤ g → Thorn.result a u v g → Cairn.test a u v g → Quince.limits u v g → Thyme.extra a u v g → Sweetgum.result a u v g → ¬AP a u v g

theorem short_iff : Sweetgum.short_range ↔ short_range := by
  constructor
  · intro h u v f w b c r d k _ q a g l z s j t e x
    exact h u v f w b c r d k q a g l z s j t e x
  intro h u v f w b c r d k q a g l z s j t e x m
  by_cases p : u=2 ∧ v=5
  · obtain ⟨rfl,rfl⟩ := p
    exact seven_two_empty _ _ (Fork.here f l).gp.ne' m
  exact h u v f w b c r d k (by omega) q a g l z s j t e x m

theorem h2 : H2 ↔ short_range ∧ Sweetgum.long := Sweetgum.h2.trans (and_congr short_iff Iff.rfl)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Aspen.remains ∧ (short_range ∧ Sweetgum.long) ∧ Brace.late :=
  Sweetgum.mother.trans (and_congr Iff.rfl (and_congr (and_congr short_iff Iff.rfl) Iff.rfl))

end A366724.Dune
#check @A366724.Dune.mother
#print axioms A366724.Dune.short_iff
#print axioms A366724.Dune.h2
#print axioms A366724.Dune.mother
