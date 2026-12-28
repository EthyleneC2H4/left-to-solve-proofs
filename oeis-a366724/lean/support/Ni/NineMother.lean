import ReedGate
import PylonNine

namespace A366724.Nine
open Fork Pylon OMA.R_oeis_a366724_R2

def short : Prop := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 →
    (u ≠ 5 ∨ v ≠ 2) → Pylon.live u v → ∀ a g : ℕ, large a u v g → 2^4096 ≤ g → ¬AP a u v g

def long : Prop := ∀ u v : ℕ, starts u v → 6 ≤ u → Pylon.live u v →
    ∀ t : ℝ, limit u v t → ∀ n : ℕ, ∀ a g : ℕ,
      large a u v g → ¬ certify a u v g ((direction u v t).convergent n)

theorem small_iff : Reed.rays ↔ short := by
  constructor
  · intro h u v q l b c _ a g t p
    exact h u v q l b c a g t p
  intro h u v q l b c a g t p e
  have gp := t.2.1
  exact h u v q l b c (Pylon.test (by omega) e) a g t p e

theorem long_iff : Fork.continued ↔ long := by
  constructor
  · intro h u v q b _ t p n a g z
    exact h u v q b t p n a g z
  intro h u v q b t p n a g z w
  have gp := z.2.1
  have e := closes (by exact_mod_cast q.2.1) _ w
  exact h u v q b (Pylon.test (by omega) e) t p n a g z w

theorem h2 : H2 ↔ short ∧ long := Reed.h2.trans (and_congr small_iff long_iff)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ H1 ∧ (short ∧ long) ∧ H3 :=
  Reed.mother.trans (and_congr_right fun _ ↦ and_congr_left fun _ ↦ and_congr small_iff long_iff)

end A366724.Nine
#check @A366724.Nine.mother
#print axioms A366724.Nine.small_iff
#print axioms A366724.Nine.long_iff
#print axioms A366724.Nine.h2
#print axioms A366724.Nine.mother
