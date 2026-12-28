import VinePath
import HavenMother
import Through1000001
import PencilLink
import SpanJump

namespace A366724.Vine
open OMA.R_oeis_a366724_R2

variable {v x m : ℕ} {u : ℕ → ℕ}

theorem stages (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    1000000 < u (v+1) ∧ 5^((v+1)/2) ≤ u (v+1) ∧ 5^v ≤ u (v+1)^2 := by
  have b := Beam.last_bound Beam.up1000000 (N:=1000000) (by decide) (by decide) hv hm p
  exact ⟨b,fifth hm p b.le,square hm p b.le⟩

def late : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ, 2 ≤ v → 1 ≤ m → Cross.path v x m u →
  let K := u (v+1)
  1000000 < K → 5^((v+1)/2) ≤ K → K^14 ≤ (10^31*(K+2-u 0))^17 →
  K^65 < (120*10^31*(v+1)*m)^17 → K^(4*v+3) < (491520*(v+1)*m)^(v+1) →
  Energy.Required v m (u 0) K u → False

theorem h3 : H3 ↔ late := by
  rw [Dec26.third]
  constructor
  · intro h v x m u hv hm p K b _ z t _ g
    exact h v x m u hv hm p (by omega) z t g
  intro h v x m u hv hm p K _ z t g
  obtain ⟨b,l,_⟩ := stages hv hm p
  exact h v x m u hv hm p b l z t (Span.stride hv hm p rfl) g

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔ Haven.remains ∧ (Nine.short ∧ Nine.long) ∧ late :=
  Haven.mother.trans (and_congr_right fun _ ↦ and_congr_right fun _ ↦ h3)

end A366724.Vine
#check @A366724.Vine.stages
#check @A366724.Vine.mother
#print axioms A366724.Vine.stages
#print axioms A366724.Vine.h3
#print axioms A366724.Vine.mother
