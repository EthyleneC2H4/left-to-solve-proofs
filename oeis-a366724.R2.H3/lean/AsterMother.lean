import LyricMother
import AsterCore

namespace A366724.Aster
open OMA.R_oeis_a366724_R2

variable {v x m K : ℕ} {u : ℕ → ℕ}

def rates (v m K : ℕ) := Lyric.growth v m K ∧
  ∀ p q : ℕ, p.Prime → p=4*q+1 → 2*p ≤ v+2 →
    K^(4*Ilex.power p q-1) < (10^6*height p (p*q)*(v+1)^3*m)^(Ilex.power p q)

theorem applies (g : Lyric.growth v m K) : rates v m K := by
  refine ⟨g,?_⟩
  intro p q h e b
  let _ : Fact p.Prime := ⟨h⟩
  have := Ilex.prime_size e
  exact g (2*p-1) _ _ (by omega) (by omega) (quadratic e)

theorem path (hm : 1 ≤ m) (h : Cross.path v x m u) :
    rates v m (u (v+1)) := applies (Lyric.unconditional hm h)

theorem bound {p q : ℕ} (hp : p.Prime) (e : p=4*q+1) (b : 2*p ≤ v+2)
    (hm : 1 ≤ m) (h : Cross.path v x m u) :
    (u (v+1))^(4*Ilex.power p q-1) < (10^6*height p (p*q)*(v+1)^3*m)^(Ilex.power p q) :=
  (path hm h).2 p q hp e b

def late : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ, 2 ≤ v → 1 ≤ m → Cross.path v x m u →
  let K := u (v+1)
  1000000 < K → 5^((v+1)/2) ≤ K → K^14 ≤ (10^31*(K+2-u 0))^17 →
  K^65 < (120*10^31*(v+1)*m)^17 → K^(4*v+3) < (491520*(v+1)*m)^(v+1) →
  Energy.Required v m (u 0) K u →
  Spire.away v x m K → Aura.bans v x m K → Aura.far v x m K →
  Rill.separation v x m K u → Rill.powers v x m →
  Dell.Restrict v x m K u → Dell.rare v x m K → Marlow.guard v x m K → rates v m K → False

theorem late_iff : Lyric.late ↔ late := by
  constructor
  · intro f v x m u hv hm p K k a b c d e j r s i l w y g t
    exact f v x m u hv hm p k a b c d e j r s i l w y g t.1
  intro f v x m u hv hm p K k a b c d e j r s i l w y g t
  exact f v x m u hv hm p k a b c d e j r s i l w y g (applies t)

theorem h3 : H3 ↔ late := Lyric.h3.trans late_iff

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Opal.remains ∧ (Quince.short ∧ Quince.long) ∧ late :=
  Lyric.mother.trans (and_congr Iff.rfl (and_congr Iff.rfl late_iff))

end A366724.Aster
#check @A366724.Aster.mother
#print axioms A366724.Aster.bound
#print axioms A366724.Aster.h3
#print axioms A366724.Aster.mother
