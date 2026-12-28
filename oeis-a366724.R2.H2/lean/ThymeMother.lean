import BraceMother
import NettleSquareCore
import PineAt45q23
import PineAt47q21
import PineAt49q19
import PineAt53q23
import PineAt73q19
import PineAt77q23
import PineAt93q23
import PineAt101q23

namespace A366724.Thyme
open Fork OMA.R_oeis_a366724_R2

def extra (a u v g : ℕ) : Prop :=
  Fennel.Tight a u v g ∧ 7*v < 30*u ∧
  (4*(a:ℤ))^12 < 3^12*10^1134*((g:ℤ)*v)^25 ∧
  (480 < (g:ℤ)*v ∧ Nettle.condition a u v g) ∧
  (11 ≠ u ∨ 46 ≠ v) ∧
  (23 ≠ u ∨ 22 ≠ v) ∧
  (21 ≠ u ∨ 26 ≠ v) ∧
  (19 ≠ u ∨ 30 ≠ v) ∧
  (23 ≠ u ∨ 30 ≠ v) ∧
  (19 ≠ u ∨ 54 ≠ v) ∧
  (23 ≠ u ∨ 54 ≠ v) ∧
  (23 ≠ u ∨ 70 ≠ v) ∧
  (23 ≠ u ∨ 78 ≠ v)

theorem required {u v a g : ℕ} (f : starts u v) (l : Fork.large a u v g)
    (p : AP a u v g) : extra a u v g := by
  have i := Fork.here f l
  have c : 0 < (a:ℤ) := by exact_mod_cast l.1
  have d := i.high
  have m : 2 ≤ (g:ℤ)*u := by rw [mul_comm];omega
  have q := Nettle.combined c i.up i.vp i.gp (by exact_mod_cast l.2.2) (Cairn.cp f.2.2.1) p
  unfold extra
  refine ⟨Fennel.ratio c i.up i.vp i.gp p,?_,Fennel.height c i.up i.vp i.gp m p,q,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · exact_mod_cast Fennel.edge c i.up i.vp i.gp p
  · by_contra! c
    obtain ⟨rfl,rfl⟩ := c
    exact Pine.ray57_11_empty _ _ i.gp.ne' p
  · by_contra! c
    obtain ⟨rfl,rfl⟩ := c
    exact Pine.ray45_23_empty _ _ i.gp.ne' p
  · by_contra! c
    obtain ⟨rfl,rfl⟩ := c
    exact Pine.ray47_21_empty _ _ i.gp.ne' p
  · by_contra! c
    obtain ⟨rfl,rfl⟩ := c
    exact Pine.ray49_19_empty _ _ i.gp.ne' p
  · by_contra! c
    obtain ⟨rfl,rfl⟩ := c
    exact Pine.ray53_23_empty _ _ i.gp.ne' p
  · by_contra! c
    obtain ⟨rfl,rfl⟩ := c
    exact Pine.ray73_19_empty _ _ i.gp.ne' p
  · by_contra! c
    obtain ⟨rfl,rfl⟩ := c
    exact Pine.ray77_23_empty _ _ i.gp.ne' p
  · by_contra! c
    obtain ⟨rfl,rfl⟩ := c
    exact Pine.ray93_23_empty _ _ i.gp.ne' p
  · by_contra! c
    obtain ⟨rfl,rfl⟩ := c
    exact Pine.ray101_23_empty _ _ i.gp.ne' p

def short := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 →
    (u ≠ 5 ∨ v ≠ 2) → (u ≠ 3 ∨ v ≠ 1) → (u ≠ 3 ∨ v ≠ 2) → (u ≠ 2 ∨ v ≠ 1) → Timber.live u v → ∀ a g : ℕ,
    Fork.large a u v g → 2^4096 ≤ g → Thorn.result a u v g → Cairn.test a u v g → Quince.limits u v g → extra a u v g → ¬AP a u v g

def long := ∀ u v : ℕ, starts u v → 6 ≤ u → (u ≠ 11 ∨ v ≠ 38) → Pylon.live u v →
    ∀ t : ℝ, Fork.limit u v t → ∀ n : ℕ, ∀ a g : ℕ, Fork.large a u v g →
      ((128*(u:ℤ))^128 ≤ g → (Timber.row u v).Infinite) →
      (Thorn.clear u v → Thorn.result a u v g) → Cairn.test a u v g → Quince.limits u v g → extra a u v g →
      ¬certify a u v g ((direction u v t).convergent n)

theorem short_iff : Quince.short ↔ short := by
  constructor
  · intro h u v f w b c r d k q a g l z s j t _
    exact h u v f w b c r d k q a g l z s j t
  intro h u v f w b c r d k q a g l z s j t m
  exact h u v f w b c r d k q a g l z s j t (required f l m) m

theorem long_iff : Quince.long ↔ long := by
  constructor
  · intro h u v f w b q t p n a g l y s j e _
    exact h u v f w b q t p n a g l y s j e
  intro h u v f w b q t p n a g l y s j e m
  have d := Fork.closes (by exact_mod_cast f.2.1) _ m
  exact h u v f w b q t p n a g l y s j e (required f l d) m

theorem h2 : H2 ↔ short ∧ long := Quince.h2.trans (and_congr short_iff long_iff)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Opal.remains ∧ (short ∧ long) ∧ Brace.late :=
  Brace.mother.trans (and_congr Iff.rfl (and_congr (and_congr short_iff long_iff) Iff.rfl))

end A366724.Thyme
#check @A366724.Thyme.mother
#print axioms A366724.Thyme.required
#print axioms A366724.Thyme.h2
#print axioms A366724.Thyme.mother
