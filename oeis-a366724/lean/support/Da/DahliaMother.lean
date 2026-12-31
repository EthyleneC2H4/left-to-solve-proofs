import ThymeMother
import LilacCore
import DahliaFinal
namespace A366724.Dahlia
open OMA.R_oeis_a366724_R2

def remains := ∀ b c w z n : ℕ, Mirror.window b c → Jade.tests b c w →
    w=z^2*n → Squarefree n → 15419 < n → Haven.branches b c n →
    (∀ i : ℕ, Fjord.arc b c ≠ (i:ℤ)^2) → Opal.condition b c →
    (∀ k d : ℕ, k ∈ Cairn.units → Odd d → d%3≠0 → n=k*d → Lilac.rules b c d k) →
    ¬Jade.hit b c w

theorem updated : Opal.remains ↔ remains := by
  constructor
  · intro s b c w z n l t e u h i j v _
    exact s b c w z n l t e u (by omega) i j v
  intro s b c w z n l t e u h i j v g
  have p : 100≤b := (show 100≤10^40 by decide).trans l.1
  have y := lower (by omega) g e u h
  refine s b c w z n l t e u y i j v ?_ g
  intro k d a o q r
  rw [r] at e
  exact Lilac.apply_rules p g e a o q

theorem h1 : H1 ↔ remains := Opal.h1.trans updated

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      remains ∧ (Thyme.short ∧ Thyme.long) ∧ Brace.late :=
  Thyme.mother.trans (and_congr updated Iff.rfl)

end A366724.Dahlia
#check @A366724.Dahlia.mother
#print axioms A366724.Dahlia.updated
#print axioms A366724.Dahlia.h1
#print axioms A366724.Dahlia.mother
