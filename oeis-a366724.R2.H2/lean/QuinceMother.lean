import OpalMother
import QuinceAll

namespace A366724.Quince
open Fork OMA.R_oeis_a366724_R2

def limits (u v g : ℕ) := family ((g:ℤ)*(2*(u:ℤ)+v)) ((g:ℤ)*v)

theorem eligible {u v a g : ℕ} (f : starts u v) (e : Fork.large a u v g)
    (p : AP a u v g) : limits u v g :=
  uniform (by exact_mod_cast e.1) (by exact_mod_cast f.1) (by exact_mod_cast f.2.1)
    (by exact_mod_cast e.2.1) p

def short := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 →
    (u ≠ 5 ∨ v ≠ 2) → (u ≠ 3 ∨ v ≠ 1) → (u ≠ 3 ∨ v ≠ 2) → (u ≠ 2 ∨ v ≠ 1) → Timber.live u v → ∀ a g : ℕ,
    Fork.large a u v g → 2^4096 ≤ g → Thorn.result a u v g → Cairn.test a u v g → limits u v g → ¬AP a u v g

def long := ∀ u v : ℕ, starts u v → 6 ≤ u → (u ≠ 11 ∨ v ≠ 38) → Pylon.live u v →
    ∀ t : ℝ, Fork.limit u v t → ∀ n : ℕ, ∀ a g : ℕ, Fork.large a u v g →
      ((128*(u:ℤ))^128 ≤ g → (Timber.row u v).Infinite) →
      (Thorn.clear u v → Thorn.result a u v g) → Cairn.test a u v g → limits u v g →
      ¬certify a u v g ((direction u v t).convergent n)

theorem short_iff : Cairn.short ↔ short := by
  constructor
  · intro h u v f w b c r d k q a g l z s j _
    exact h u v f w b c r d k q a g l z s j
  intro h u v f w b c r d k q a g l z s j m
  exact h u v f w b c r d k q a g l z s j (eligible f l m) m

theorem long_iff : Cairn.long ↔ long := by
  constructor
  · intro h u v f w b q t p n a g l y s j _
    exact h u v f w b q t p n a g l y s j
  intro h u v f w b q t p n a g l y s j m
  have d := Fork.closes (by exact_mod_cast f.2.1) _ m
  exact h u v f w b q t p n a g l y s j (eligible f l d) m

theorem h2 : H2 ↔ short ∧ long := Cairn.h2.trans (and_congr short_iff long_iff)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Opal.remains ∧ (short ∧ long) ∧ Marlow.late :=
  Opal.mother.trans (and_congr Iff.rfl (and_congr (and_congr short_iff long_iff) Iff.rfl))

end A366724.Quince
#check @A366724.Quince.mother
#print axioms A366724.Quince.eligible
#print axioms A366724.Quince.h2
#print axioms A366724.Quince.mother
