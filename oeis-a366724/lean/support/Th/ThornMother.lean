import TimberMother
import ThornFinal
import PineAt49q11

namespace A366724.Thorn
open Fork OMA.R_oeis_a366724_R2

def short := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 →
    (u ≠ 5 ∨ v ≠ 2) → Timber.live u v → ∀ a g : ℕ, Fork.large a u v g →
    2^4096 ≤ g → result a u v g → ¬AP a u v g

def long := ∀ u v : ℕ, starts u v → 6 ≤ u → (u ≠ 11 ∨ v ≠ 38) → Pylon.live u v →
    ∀ t : ℝ, limit u v t → ∀ n : ℕ, ∀ a g : ℕ, Fork.large a u v g →
      ((128*(u:ℤ))^128 ≤ g → (Timber.row u v).Infinite) →
      (clear u v → result a u v g) →
      ¬certify a u v g ((direction u v t).convergent n)

theorem short_iff : Timber.short ↔ short := by
  constructor
  · intro h u v f w b c q a g l z _
    exact h u v f w b c q a g l z
  intro h u v f w b c q a g l z m
  have t := bounded w (by omega) f.2.2.1 (by exact_mod_cast l.1) (Fork.here f l) m
  exact h u v f w b c q a g l z t m

theorem long_iff : Timber.long ↔ long := by
  constructor
  · intro h u v f w _ q t p n a g l y _
    exact h u v f w q t p n a g l y
  intro h u v f w q t p n a g l y m
  have d := closes (by exact_mod_cast f.2.1) _ m
  have e := fun z : clear u v ↦ insight z (by exact_mod_cast l.1) (Fork.here f l) d
  by_cases r : u=11 ∧ v=38
  · obtain ⟨rfl,rfl⟩ := r
    exact Pine.ray49_11_empty _ _ (Fork.here f l).gp.ne' d
  have s : u ≠ 11 ∨ v ≠ 38 := by omega
  exact h u v f w s q t p n a g l y e m

theorem h2 : H2 ↔ short ∧ long := Timber.h2.trans (and_congr short_iff long_iff)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ Haven.remains ∧ (short ∧ long) ∧ Vine.late :=
  Timber.mother.trans (and_congr_right fun _ ↦ and_congr_left fun _ ↦ and_congr short_iff long_iff)

end A366724.Thorn
#check @A366724.Thorn.mother
#print axioms A366724.Thorn.short_iff
#print axioms A366724.Thorn.long_iff
#print axioms A366724.Thorn.h2
#print axioms A366724.Thorn.mother
