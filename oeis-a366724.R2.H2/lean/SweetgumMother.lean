import MulberryMother
import SweetgumAll

namespace A366724.Sweetgum
open Fork OMA.R_oeis_a366724_R2

def result (a u v g : ℕ) :=
  Mulberry.result a u v g ∧ (Yarrow.Twin (g*v:ℕ) ∨ sparse_region (g*v))

theorem required {u v a g : ℕ} (f : starts u v) (l : Fork.large a u v g)
    (p : AP a u v g) : result a u v g := by
  have i := Fork.here f l
  have x : 0<g*v := by exact_mod_cast mul_pos i.gp i.vp
  refine ⟨Mulberry.required f l p,either x (a:=a) (u:=(g:ℤ)*u)
    (by exact_mod_cast l.1) (mul_pos i.gp i.up) ?_ ?_⟩
  · rw [Nat.cast_mul,show 2*((g:ℤ)*u)+g*v=(g:ℤ)*(2*u+v) by ring]
    exact_mod_cast l.2.2
  rw [Nat.cast_mul]
  exact Sable.rescale p

def short_range := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 →
    (u ≠ 5 ∨ v ≠ 2) → (u ≠ 3 ∨ v ≠ 1) → (u ≠ 3 ∨ v ≠ 2) → (u ≠ 2 ∨ v ≠ 1) → Timber.live u v → ∀ a g : ℕ,
    Fork.large a u v g → 2^4096 ≤ g → Thorn.result a u v g → Cairn.test a u v g → Quince.limits u v g → Thyme.extra a u v g → result a u v g → ¬AP a u v g

def long := ∀ u v : ℕ, starts u v → 6 ≤ u → (u ≠ 11 ∨ v ≠ 38) → Pylon.live u v →
    ∀ t : ℝ, Fork.limit u v t → ∀ n : ℕ, ∀ a g : ℕ, Fork.large a u v g →
      ((128*(u:ℤ))^128 ≤ g → (Timber.row u v).Infinite) →
      (Thorn.clear u v → Thorn.result a u v g) → Cairn.test a u v g → Quince.limits u v g → Thyme.extra a u v g → result a u v g →
      ¬certify a u v g ((direction u v t).convergent n)

theorem short_iff : Thyme.short ↔ short_range := by
  constructor
  · intro h u v f w b c r d k q a g l z s j t e _
    exact h u v f w b c r d k q a g l z s j t e
  intro h u v f w b c r d k q a g l z s j t e m
  exact h u v f w b c r d k q a g l z s j t e (required f l m) m

theorem long_iff : Thyme.long ↔ long := by
  constructor
  · intro h u v f w b q t p n a g l y s j e x _
    exact h u v f w b q t p n a g l y s j e x
  intro h u v f w b q t p n a g l y s j e x m
  have d := Fork.closes (by exact_mod_cast f.2.1) _ m
  exact h u v f w b q t p n a g l y s j e x (required f l d) m

theorem h2 : H2 ↔ short_range ∧ long := Thyme.h2.trans (and_congr short_iff long_iff)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Aspen.remains ∧ (short_range ∧ long) ∧ Brace.late :=
  Aspen.mother.trans (and_congr Iff.rfl (and_congr (and_congr short_iff long_iff) Iff.rfl))

end A366724.Sweetgum
#check @A366724.Sweetgum.mother
#print axioms A366724.Sweetgum.required
#print axioms A366724.Sweetgum.h2
#print axioms A366724.Sweetgum.mother
