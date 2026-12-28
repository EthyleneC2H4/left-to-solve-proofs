import RheaMother
import BraceStage
import Brace6x7Full

namespace A366724.Brace
open OMA.R_oeis_a366724_R2
variable {v x m : ℕ} {u : ℕ → ℕ}

theorem closed : Full codeBase 6 7 := by
  rw [show (codeBase:ℤ)=Run6x7.B by decide +kernel]
  exact Run6x7.supported

theorem unconditional (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    Control v m (u 0) (u (v+1)) := absolute closed hv hm p

theorem uniform (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    (u (v+1))^27 < (10^1762*m)^7 ∧
    (u (v+1))^6 < (10^1762*(u (v+1)+2-u 0))^7 :=
  ⟨(unconditional hv hm p).1,(unconditional hv hm p).2.1⟩

def late : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ, 2 ≤ v → 1 ≤ m → Cross.path v x m u →
  let K := u (v+1)
  1000000 < K → 5^((v+1)/2) ≤ K → K^14 ≤ (10^31*(K+2-u 0))^17 →
  K^65 < (120*10^31*(v+1)*m)^17 → K^(4*v+3) < (491520*(v+1)*m)^(v+1) →
  Energy.Required v m (u 0) K u →
  Spire.away v x m K → Aura.bans v x m K → Aura.far v x m K →
  Rill.separation v x m K u → Rill.powers v x m →
  Linden.Conditions v x m u → Marlow.guard v x m K → Aster.rates v m K →
  Control v m (u 0) K → False

theorem late_iff : Rhea.late ↔ late := by
  constructor
  · intro f v x m u hv hm p K k a b c d e j r s i l w y g _
    exact f v x m u hv hm p k a b c d e j r s i l w y g
  intro f v x m u hv hm p K k a b c d e j r s i l w y g
  exact f v x m u hv hm p k a b c d e j r s i l w y g (unconditional hv hm p)

theorem h3 : H3 ↔ late := Rhea.h3.trans late_iff

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Opal.remains ∧ (Quince.short ∧ Quince.long) ∧ late :=
  Rhea.mother.trans (and_congr Iff.rfl (and_congr Iff.rfl late_iff))

end A366724.Brace
#check @A366724.Brace.mother
#print axioms A366724.Brace.closed
#print axioms A366724.Brace.unconditional
#print axioms A366724.Brace.uniform
#print axioms A366724.Brace.h3
#print axioms A366724.Brace.mother
