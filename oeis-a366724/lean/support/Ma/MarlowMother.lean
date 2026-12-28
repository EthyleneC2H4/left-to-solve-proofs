import DellMother
import MarlowLink

namespace A366724.Marlow
open OMA.R_oeis_a366724_R2
variable {v x m : ℕ} {u : ℕ → ℕ}

def late : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ, 2 ≤ v → 1 ≤ m → Cross.path v x m u →
  let K := u (v+1)
  1000000 < K → 5^((v+1)/2) ≤ K → K^14 ≤ (10^31*(K+2-u 0))^17 →
  K^65 < (120*10^31*(v+1)*m)^17 → K^(4*v+3) < (491520*(v+1)*m)^(v+1) →
  Energy.Required v m (u 0) K u →
  Spire.away v x m K → Aura.bans v x m K → Aura.far v x m K →
  Rill.separation v x m K u → Rill.powers v x m →
  Dell.Restrict v x m K u → Dell.rare v x m K → guard v x m K → False

theorem late_iff : Dell.late ↔ late := by
  constructor
  · intro f v x m u hv hm p K k a b c d e j r s i l w y _
    exact f v x m u hv hm p k a b c d e j r s i l w y
  intro f v x m u hv hm p K k a b c d e j r s i l w y
  exact f v x m u hv hm p k a b c d e j r s i l w y (unconditional hv hm p)

theorem h3 : H3 ↔ late := Dell.h3.trans late_iff

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Maple.remains ∧ (Pollen.short ∧ Thorn.long) ∧ late :=
  Dell.mother.trans (and_congr Iff.rfl (and_congr Iff.rfl late_iff))

end A366724.Marlow
#check @A366724.Marlow.mother
#print axioms A366724.Marlow.late_iff
#print axioms A366724.Marlow.h3
#print axioms A366724.Marlow.mother
