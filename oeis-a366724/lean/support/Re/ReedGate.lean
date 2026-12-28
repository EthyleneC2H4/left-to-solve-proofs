import CliffGate
import ReedFinal

namespace A366724.Reed
open Fork OMA.R_oeis_a366724_R2

theorem jumps {a b c : ℕ} (ha : 1 ≤ a) (l : a < b) (r : b < c)
    (h : Secant.Q a+Secant.Q c=2*Secant.Q b) :
    ¬(c-b) ∣ (b-a) ∧ 5*(b-a) ≠ 7*(c-b) := by
  have w : Moving.Actual a (b-a) (c-b) := by
    refine ⟨ha,by omega,by omega,?_⟩
    rw [show a+(b-a)=b by omega,show b+(c-b)=c by omega]
    exact h
  refine ⟨Cliff.not_divisible ha l r h w.fall,?_⟩
  intro p
  let g := (c-b)/5
  have v : b=a+7*g := by unfold g;omega
  have t : c=a+12*g := by unfold g;omega
  apply jump a g (by unfold g;omega)
  rw [v,t] at h
  unfold Secant.Q at h
  push_cast at h
  exact h

def rays : Prop := ∀ u v : ℕ, starts u v → 2 ≤ u → u ≤ 5 →
    (u ≠ 5 ∨ v ≠ 2) → ∀ a g : ℕ, large a u v g → 2^4096 ≤ g → ¬AP a u v g

theorem reduce : Cliff.rays ↔ rays := by
  constructor
  · intro h u v k f s _ a g p r
    exact h u v k f s a g p r
  intro h u v k f s a g p r e
  by_cases c : u=5 ∧ v=2
  · obtain ⟨rfl,rfl⟩ := c
    have z := p.2.1
    exact seven_fifths a g (by omega) e
  exact h u v k f s (by omega) a g p r e

theorem h2 : H2 ↔ rays ∧ continued :=
  Cliff.h2.trans (and_congr reduce Iff.rfl)

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ H1 ∧ (rays ∧ continued) ∧ H3 :=
  Cliff.mother.trans (and_congr_right fun _ ↦ and_congr_left fun _ ↦ and_congr reduce Iff.rfl)

end A366724.Reed
#check @A366724.Reed.jumps
#check @A366724.Reed.mother
#print axioms A366724.Reed.jumps
#print axioms A366724.Reed.reduce
#print axioms A366724.Reed.h2
#print axioms A366724.Reed.mother
