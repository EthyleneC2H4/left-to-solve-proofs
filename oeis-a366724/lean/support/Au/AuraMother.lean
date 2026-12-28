import CedarMother
import AuraAll

namespace A366724.Aura
open OMA.R_oeis_a366724_R2

variable {v x m p q n : ℕ} {u : ℕ → ℕ}

def far (v x m K : ℕ) := ∀ p q n : ℕ, 0 < p → 0 < q → 1 ≤ n →
  p*Spire.cap q^(2*n+2) ≤ q*(v+1)+p →
    K^(4*n+1) ≤ (Spire.test p q x m).natAbs^(n+1)

theorem unconditional (hv : 2 ≤ v) (hm : 1 ≤ m) (f : Cross.path v x m u) :
    Spire.away v x m (u (v+1)) ∧ bans v x m (u (v+1)) ∧ far v x m (u (v+1)) := by
  obtain ⟨k,_,z⟩ := Vine.stages hv hm f
  refine ⟨?_,path hv hm f rfl k.le,fun _ _ _ hp hq hn r ↦
    power_gap hv hm f rfl k.le hp hq hn r⟩
  rcases lt_or_ge v 3 with h|h
  · intro i l d hl hd _ w
    have t := Nat.pow_le_pow_left hd 2
    have q := Nat.le_mul_of_pos_right (1+d^2) hl
    omega
  exact Spire.escape h f rfl k.le z

def late : Prop := ∀ v x m : ℕ, ∀ u : ℕ → ℕ, 2 ≤ v → 1 ≤ m → Cross.path v x m u →
  let K := u (v+1)
  1000000 < K → 5^((v+1)/2) ≤ K → K^14 ≤ (10^31*(K+2-u 0))^17 →
  K^65 < (120*10^31*(v+1)*m)^17 → K^(4*v+3) < (491520*(v+1)*m)^(v+1) →
  Energy.Required v m (u 0) K u →
  Spire.away v x m K → bans v x m K → far v x m K → False

theorem late_iff : Vine.late ↔ late := by
  constructor
  · intro h v x m u hv hm f K k a b c d e _ _ _
    exact h v x m u hv hm f k a b c d e
  intro h v x m u hv hm f K k a b c d e
  obtain ⟨j,r,s⟩ := unconditional hv hm f
  exact h v x m u hv hm f k a b c d e j r s

theorem h3 : H3 ↔ late := Vine.h3.trans late_iff

theorem mother :
    (type_of% @OMA.S_oeis_a366724.main) ↔
      Maple.remains ∧ (Cedar.short ∧ Thorn.long) ∧ late :=
  Cedar.mother.trans (and_congr Iff.rfl (and_congr Iff.rfl late_iff))

end A366724.Aura
#check @A366724.Aura.unconditional
#check @A366724.Aura.mother
#print axioms A366724.Aura.unconditional
#print axioms A366724.Aura.h3
#print axioms A366724.Aura.mother
