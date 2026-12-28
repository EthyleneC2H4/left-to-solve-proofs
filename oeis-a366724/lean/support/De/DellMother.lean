import PollenMother
import DellLink

namespace A366724.Dell
open OMA.R_oeis_a366724_R2
variable {v x m : ℕ} {u : ℕ → ℕ}

theorem unconditional (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    let K := u (v+1)
    Restrict v x m K u ∧ rare v x m K := by
  have a := (Vine.stages hv hm p).1.le
  have b := Vine.square hm p a
  exact ⟨limited hv p rfl a b,gaps hv p rfl a b⟩

def late : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ, 2 ≤ v → 1 ≤ m → Cross.path v x m u →
  let K := u (v+1)
  1000000 < K → 5^((v+1)/2) ≤ K → K^14 ≤ (10^31*(K+2-u 0))^17 →
  K^65 < (120*10^31*(v+1)*m)^17 → K^(4*v+3) < (491520*(v+1)*m)^(v+1) →
  Energy.Required v m (u 0) K u →
  Spire.away v x m K → Aura.bans v x m K → Aura.far v x m K →
  Rill.separation v x m K u → Rill.powers v x m →
  Restrict v x m K u → rare v x m K → False

theorem late_iff : Elmwood.late ↔ late := by
  constructor
  · intro h v x m u hv hm f K k a b c d e j r s i l _ _
    obtain ⟨_,_,q,t⟩ := Elmwood.unconditional hv hm f
    exact h v x m u hv hm f k a b c d e j r s i l q t
  intro h v x m u hv hm f K k a b c d e j r s i l _ _
  obtain ⟨q,t⟩ := unconditional hv hm f
  exact h v x m u hv hm f k a b c d e j r s i l q t

theorem h3 : H3 ↔ late := Elmwood.h3.trans late_iff

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Maple.remains ∧ (Pollen.short ∧ Thorn.long) ∧ late :=
  Pollen.mother.trans (and_congr Iff.rfl (and_congr Iff.rfl late_iff))

end A366724.Dell
#check @A366724.Dell.mother
#print axioms A366724.Dell.unconditional
#print axioms A366724.Dell.h3
#print axioms A366724.Dell.mother
