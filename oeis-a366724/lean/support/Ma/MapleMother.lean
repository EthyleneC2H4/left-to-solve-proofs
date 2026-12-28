import ThornMother
import MapleFinal

namespace A366724.Maple
open OMA.R_oeis_a366724_R2

def remains := ∀ b c w z n : ℕ, Mirror.window b c → Jade.tests b c w →
    w=z^2*n → Squarefree n → 11962 < n → Haven.branches b c n →
    (∀ i : ℕ, Fjord.arc b c ≠ (i:ℤ)^2) → ¬Jade.hit b c w

theorem h1 : H1 ↔ remains := by
  rw [Jade.h1]
  constructor
  · intro s b c w z n g t _ _ _ _ _
    exact s b c w g t
  intro s b c w g t f
  have l : 10 ≤ b := (show 10 ≤ 10^40 by decide).trans g.1
  have p := Nat.pos_of_ne_zero (show w≠0 from fun r ↦ Jade.no_five f (by rw [r];simp))
  obtain ⟨n,z,_,_,e,u⟩ := Nat.sq_mul_squarefree_of_pos p
  exact s b c w z n g t e.symm u (lower l f e.symm u)
    (Haven.alternative l f e.symm u) (Haven.excludes l f) f

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ remains ∧ (Thorn.short ∧ Thorn.long) ∧ Vine.late :=
  Thorn.mother.trans (and_congr (Haven.h1.symm.trans h1) Iff.rfl)

end A366724.Maple
#check @A366724.Maple.mother
#print axioms A366724.Maple.h1
#print axioms A366724.Maple.mother
