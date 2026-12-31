import BrookMother
import AspenFloor

namespace A366724.Aspen
open OMA.R_oeis_a366724_R2

def remains := ∀ b c w z n : ℕ, Mirror.window b c → Jade.tests b c w →
    w=z^2*n → Squarefree n → 65536 < n → Haven.branches b c n →
    (∀ i : ℕ, Fjord.arc b c ≠ (i:ℤ)^2) → Opal.condition b c →
    (∀ k d : ℕ, k ∈ Cairn.units → Odd d → d%3≠0 → n=k*d → Lilac.rules b c d k) →
    Twig.extra b c → Brook.gate b c n → ¬Jade.hit b c w

theorem update : Brook.remains ↔ remains := by
  constructor
  · intro s b c w z n l t e u h i j v a q r
    exact s b c w z n l t e u (by omega) i j v a q r
  intro s b c w z n l t e u _ i j v a q r g
  have p : 10≤b := (show 10≤10^40 by decide).trans l.1
  exact s b c w z n l t e u (lower p g e u) i j v a q r g

theorem h1 : H1 ↔ remains := Brook.h1.trans update

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      remains ∧ (Thyme.short ∧ Thyme.long) ∧ Brace.late :=
  Brook.mother.trans (and_congr update Iff.rfl)

end A366724.Aspen
#check @A366724.Aspen.mother
#print axioms A366724.Aspen.lower
#print axioms A366724.Aspen.h1
#print axioms A366724.Aspen.mother

