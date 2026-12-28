import VineMother
import TimberFinal

namespace A366724.Timber
open Fork OMA.R_oeis_a366724_R2

def live (u v : ℕ) := Pylon.live u v ∧ (row u v).Infinite

def short := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 →
    (u ≠ 5 ∨ v ≠ 2) → live u v → ∀ a g : ℕ, Fork.large a u v g → 2^4096 ≤ g → ¬AP a u v g

def long := ∀ u v : ℕ, starts u v → 6 ≤ u → Pylon.live u v →
    ∀ t : ℝ, limit u v t → ∀ n : ℕ, ∀ a g : ℕ, Fork.large a u v g →
      ((128*(u:ℤ))^128 ≤ g → (row u v).Infinite) →
      ¬certify a u v g ((direction u v t).convergent n)

theorem short_iff : Nine.short ↔ short := by
  constructor
  · intro h u v f w b c q
    exact h u v f w b c q.1
  intro h u v f w b c q a g l z m
  have t := small_den (by exact_mod_cast l.1) (Fork.here f l) m (by exact_mod_cast b)
    (by exact_mod_cast z)
  exact h u v f w b c ⟨q,t⟩ a g l z m

theorem long_iff : Nine.long ↔ long := by
  constructor
  · intro h u v f w q t p n a g l _
    exact h u v f w q t p n a g l
  intro h u v f w q t p n a g l m
  have d := closes (by exact_mod_cast f.2.1) _ m
  have e := necessary (by exact_mod_cast l.1) (Fork.here f l) d
  exact h u v f w q t p n a g l e m

theorem h2 : H2 ↔ short ∧ long := Nine.h2.trans (and_congr short_iff long_iff)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ Haven.remains ∧ (short ∧ long) ∧ Vine.late :=
  Vine.mother.trans (and_congr_right fun _ ↦ and_congr_left fun _ ↦ and_congr short_iff long_iff)

end A366724.Timber
#check @A366724.Timber.mother
#print axioms A366724.Timber.short_iff
#print axioms A366724.Timber.long_iff
#print axioms A366724.Timber.h2
#print axioms A366724.Timber.mother
