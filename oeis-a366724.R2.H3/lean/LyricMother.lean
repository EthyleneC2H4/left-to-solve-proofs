import LyricLink
import LyricBook
import QuinceMother

namespace A366724.Lyric
open OMA.R_oeis_a366724_R2
variable {v x m : ℕ} {u : ℕ → ℕ}

def growth (v m K : ℕ) := ∀ n k H : ℕ, 4 ≤ n → n ≤ v+1 →
    ValidAt n k H → claim k H v m K

theorem unconditional (hm : 1 ≤ m) (p : Cross.path v x m u) :
    growth v m (u (v+1)) := by
  intro n k H a b f
  exact path_bound (by omega) hm p b f

theorem five (h : 3 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    u (v+1)^27 < (10^30*(v+1)^3*m)^7 := by
  have t := path_bound h hm p (by omega : 4 ≤ v+1) At5.exists_check
  rw [show (10:ℕ)^30=10^6*10^24 by rw [← pow_add]]
  exact t

theorem twelve (h : 10 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    u (v+1)^159 < (10^897*(v+1)^3*m)^40 := by
  have t := path_bound (by omega : 3 ≤ v) hm p (by omega : 11 ≤ v+1) At12.exists_check
  have e : (10:ℕ)^897=10^6*10^891 := by rw [← pow_add]
  rw [e]
  exact t

def late : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ, 2 ≤ v → 1 ≤ m → Cross.path v x m u →
  let K := u (v+1)
  1000000 < K → 5^((v+1)/2) ≤ K → K^14 ≤ (10^31*(K+2-u 0))^17 →
  K^65 < (120*10^31*(v+1)*m)^17 → K^(4*v+3) < (491520*(v+1)*m)^(v+1) →
  Energy.Required v m (u 0) K u →
  Spire.away v x m K → Aura.bans v x m K → Aura.far v x m K →
  Rill.separation v x m K u → Rill.powers v x m →
  Dell.Restrict v x m K u → Dell.rare v x m K → Marlow.guard v x m K → growth v m K → False

theorem late_iff : Marlow.late ↔ late := by
  constructor
  · intro f v x m u hv hm p K k a b c d e j r s i l w y g _
    exact f v x m u hv hm p k a b c d e j r s i l w y g
  intro f v x m u hv hm p K k a b c d e j r s i l w y g
  exact f v x m u hv hm p k a b c d e j r s i l w y g (unconditional hm p)

theorem h3 : H3 ↔ late := Marlow.h3.trans late_iff

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Opal.remains ∧ (Quince.short ∧ Quince.long) ∧ late :=
  Quince.mother.trans (and_congr Iff.rfl (and_congr Iff.rfl late_iff))

end A366724.Lyric
#check @A366724.Lyric.mother
#print axioms A366724.Lyric.unconditional
#print axioms A366724.Lyric.five
#print axioms A366724.Lyric.twelve
#print axioms A366724.Lyric.h3
#print axioms A366724.Lyric.mother
