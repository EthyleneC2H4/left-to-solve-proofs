import RheaAll
import LindenClaims
import AsterMother

namespace A366724.Rhea
open OMA.R_oeis_a366724_R2
variable {v x m : ℕ} {u : ℕ → ℕ}

theorem verified (h : 2 ≤ v) : Tested v := by
  rcases Rhea.all h with k|k
  · exact .inl k
  exact .inr (.inl k)

theorem unconditional (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    Linden.Conditions v x m u := Linden.summary (verified h) h hm p

theorem distinct {x y k l : ℕ} (h : 2 ≤ v) (p : Cross.located v x k)
    (q : Cross.located v y l) (e : x<y)
    (g : (Dell.start v:ℤ) ≤ (v+1:ℤ)*Rill.center l) :
    ¬Linden.aligned x y k l := Linden.apart (verified h) h p q e g

def late : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ, 2 ≤ v → 1 ≤ m → Cross.path v x m u →
  let K := u (v+1)
  1000000 < K → 5^((v+1)/2) ≤ K → K^14 ≤ (10^31*(K+2-u 0))^17 →
  K^65 < (120*10^31*(v+1)*m)^17 → K^(4*v+3) < (491520*(v+1)*m)^(v+1) →
  Energy.Required v m (u 0) K u →
  Spire.away v x m K → Aura.bans v x m K → Aura.far v x m K →
  Rill.separation v x m K u → Rill.powers v x m →
  Linden.Conditions v x m u → Marlow.guard v x m K → Aster.rates v m K → False

theorem late_iff : Aster.late ↔ late := by
  constructor
  · intro f v x m u hv hm p K k a b c d e j r s i l _ f₀ g₀
    obtain ⟨q,t⟩ := Dell.unconditional hv hm p
    exact f v x m u hv hm p k a b c d e j r s i l q t f₀ g₀
  intro f v x m u hv hm p K k a b c d e j r s i l _ _ f₀ g₀
  exact f v x m u hv hm p k a b c d e j r s i l (unconditional hv hm p) f₀ g₀

theorem h3 : H3 ↔ late := Aster.h3.trans late_iff

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Opal.remains ∧ (Quince.short ∧ Quince.long) ∧ late :=
  Aster.mother.trans (and_congr Iff.rfl (and_congr Iff.rfl late_iff))

end A366724.Rhea
#check @A366724.Rhea.mother
#print axioms A366724.Rhea.unconditional
#print axioms A366724.Rhea.distinct
#print axioms A366724.Rhea.h3
#print axioms A366724.Rhea.mother
