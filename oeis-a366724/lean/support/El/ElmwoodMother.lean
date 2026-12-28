import AuraMother
import ElmwoodFinal

namespace A366724.Elmwood
open OMA.R_oeis_a366724_R2

variable {v x m : ℕ} {u : ℕ → ℕ}

theorem unconditional (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    let K := u (v+1)
    Rill.separation v x m K u ∧ Rill.powers v x m ∧ Restrict v x m K u ∧ rare v x m K :=
  dates hv hm p rfl (Vine.stages hv hm p).1.le

def late : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ, 2 ≤ v → 1 ≤ m → Cross.path v x m u →
  let K := u (v+1)
  1000000 < K → 5^((v+1)/2) ≤ K → K^14 ≤ (10^31*(K+2-u 0))^17 →
  K^65 < (120*10^31*(v+1)*m)^17 → K^(4*v+3) < (491520*(v+1)*m)^(v+1) →
  Energy.Required v m (u 0) K u →
  Spire.away v x m K → Aura.bans v x m K → Aura.far v x m K → Rill.separation v x m K u → Rill.powers v x m →
  Restrict v x m K u → rare v x m K → False

theorem late_iff : Aura.late ↔ late := by
  constructor
  · intro h v x m u hv hm f K k a b c d e j r s _ _ _ _
    exact h v x m u hv hm f k a b c d e j r s
  intro h v x m u hv hm f K k a b c d e j r s
  obtain ⟨w,y,t,q⟩ := unconditional hv hm f
  exact h v x m u hv hm f k a b c d e j r s w y t q

theorem h3 : H3 ↔ late := Aura.h3.trans late_iff

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Maple.remains ∧ (Cedar.short ∧ Thorn.long) ∧ late :=
  Aura.mother.trans (and_congr Iff.rfl (and_congr Iff.rfl late_iff))

end A366724.Elmwood
#check @A366724.Elmwood.unconditional
#check @A366724.Elmwood.mother
#print axioms A366724.Elmwood.unconditional
#print axioms A366724.Elmwood.h3
#print axioms A366724.Elmwood.mother
