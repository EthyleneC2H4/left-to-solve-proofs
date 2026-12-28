import FencePath
import PinUpFull
import FenceFar
namespace A366724.Step2048
open Local Pin Fence

theorem valid : passes 2048=true :=
  Fence.complete (by decide) Fence.checked
    batchUpFull (by decide)

theorem formula {n : ℕ} (h : 1 < n) (le : n ≤ 2048) :
    24*(OMA.S_oeis_a366724.firstIdx n : ℤ) =
    ((n:ℤ)-1)*((n:ℤ)^3+3*(n:ℤ)^2-10*n+72) := Local.certified h le valid

theorem endpoint : OMA.S_oeis_a366724.firstIdx 2048 = 733721314813 := by
  have e := formula (by decide : 1 < 2048) le_rfl
  norm_num at e
  omega

theorem follows {i : ℕ} (hi : i < 733721314813) : Local.pos (OMA.S_oeis_a366724.a (i+1)) i := by
  have e := start_agree (by decide : 2 ≤ 2048)
  norm_num [Quartic.P] at e
  exact Local.actual ((passes_iff (by decide : 2 ≤ 2048)).mp valid) (by omega)

theorem near : After600.Early := by
  intro v x m u hv hm _ p _ _ l h early _ _ a b _
  obtain ⟨k,k0,k1,fail⟩ := Pin.require_up (by omega) (by omega) p rfl early l h a b
  exact fail (Pin.batchUpFull k k0 k1)

theorem distant {v x m : ℕ} {u : ℕ → ℕ}
    (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    16*v < u (v+1) ∧ 2048 ≤ u (v+1) := by
  have f := (Pin.advance Pin.batchUpFull hv hm p).resolve_right (by omega)
  exact ⟨f,Fence.ge2048 hv hm p f⟩

end A366724.Step2048
#check @A366724.Step2048.formula
#check @A366724.Step2048.endpoint
#print axioms A366724.Step2048.valid
#print axioms A366724.Step2048.formula
#print axioms A366724.Step2048.endpoint
#print axioms A366724.Step2048.follows
#check @A366724.Step2048.distant
#print axioms A366724.Step2048.distant
#print axioms A366724.Step2048.near
