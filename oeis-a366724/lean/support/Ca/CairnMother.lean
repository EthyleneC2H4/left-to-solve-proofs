import MarlowMother
import CairnFinal

namespace A366724.Cairn
open Fork OMA.R_oeis_a366724_R2

def test (a u v g : ℕ) := Cairn.Filter a u v g ∧
  ∀ b : ℕ, v=g*b → admitted b ((b:ℤ)*(2*a+1)+(g:ℤ)^2*b^2-2*(u:ℤ)^2)

theorem valid {u v a g : ℕ} (f : starts u v) (e : Fork.large a u v g)
    (p : AP a u v g) : test a u v g := by
  have q : 100 ≤ g*(2*u+v) := by have := e.2.2;omega
  refine ⟨Cairn.filter e.1 f.1 f.2.1 e.2.1 q f.2.2.1 p,?_⟩
  intro b d
  have t := congruence e.1 f.1 f.2.1 e.2.1 q f.2.2.1 p d
  rw [d] at t
  simpa only [Nat.cast_mul,translated] using t

def short := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 →
    (u ≠ 5 ∨ v ≠ 2) → (u ≠ 3 ∨ v ≠ 1) → (u ≠ 3 ∨ v ≠ 2) → (u ≠ 2 ∨ v ≠ 1) → Timber.live u v → ∀ a g : ℕ,
    Fork.large a u v g → 2^4096 ≤ g → Thorn.result a u v g → test a u v g → ¬AP a u v g

def long := ∀ u v : ℕ, starts u v → 6 ≤ u → (u ≠ 11 ∨ v ≠ 38) → Pylon.live u v →
    ∀ t : ℝ, Fork.limit u v t → ∀ n : ℕ, ∀ a g : ℕ, Fork.large a u v g →
      ((128*(u:ℤ))^128 ≤ g → (Timber.row u v).Infinite) →
      (Thorn.clear u v → Thorn.result a u v g) → test a u v g →
      ¬certify a u v g ((direction u v t).convergent n)

theorem short_iff : Pollen.short ↔ short := by
  constructor
  · intro h u v f w b c r d k q a g l z s _
    exact h u v f w b c r d k q a g l z s
  intro h u v f w b c r d k q a g l z s m
  exact h u v f w b c r d k q a g l z s (valid f l m) m

theorem long_iff : Thorn.long ↔ long := by
  constructor
  · intro h u v f w b q t p n a g l y s _
    exact h u v f w b q t p n a g l y s
  intro h u v f w b q t p n a g l y s m
  have d := Fork.closes (by exact_mod_cast f.2.1) _ m
  exact h u v f w b q t p n a g l y s (valid f l d) m

theorem h2 : H2 ↔ short ∧ long := Pollen.h2.trans (and_congr short_iff long_iff)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Maple.remains ∧ (short ∧ long) ∧ Marlow.late :=
  Marlow.mother.trans (and_congr Iff.rfl (and_congr (and_congr short_iff long_iff) Iff.rfl))

end A366724.Cairn
#check @A366724.Cairn.mother
#print axioms A366724.Cairn.valid
#print axioms A366724.Cairn.h2
#print axioms A366724.Cairn.mother
