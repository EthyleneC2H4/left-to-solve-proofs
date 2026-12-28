import OpenPath
import ExactPrefix
import NormPath

namespace A366724.Opening
open Local
variable {x m v : ℕ} {u : ℕ → ℕ}

theorem impossible (cert : RangeOK 1350 1250000)
    (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) (le : u 0 ≤ 2048) :
    2^100000 < Trio.mid (u ((v+1)/3)) := by
  let s := (v+1)/3
  have w : 3*s ≤ v+1 := by unfold s;omega
  have q : v+1 ≤ 5*s := by unfold s;omega
  have f := (Step2048.distant hv hm p).1
  obtain ⟨a,no⟩ := short hv hm p rfl f w q rfl le
  by_contra! h
  exact no (cert _ a (limited hv hm p rfl f w q le h))

theorem origin (cert : RangeOK 1350 1250000)
    (hv : 3 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) : 2048 < u 0 := by
  by_contra! h
  have cut := impossible cert (by omega) hm p h
  have z := Bend.start_bound hv hm p rfl (Step2048.distant (by omega) hm p).2
  have j := Cross.path_mono p (show (v+1)/3 ≤ v+1 by omega) le_rfl
  have b := Nat.pow_le_pow_left (show u 0+2 ≤ 2050 by omega) 2
  have top : Trio.mid (u ((v+1)/3)) ≤ 2^25 := by
    unfold Trio.mid
    norm_num at b ⊢
    omega
  have huge : (2:ℕ)^25 ≤ 2^100000 := by decide +kernel
  exact cut.not_ge (top.trans huge)

theorem bigPair (cert : RangeOK 1350 1250000)
    (hm : 1 ≤ m) (p : Cross.path 2 x m u) (le : u 0 ≤ 2048) :
    2^99999 ≤ u 1 := by
  have h := impossible cert (by decide) hm p le
  change 2^100000 < 2*u 1+1 at h
  have z : (2:ℕ)^100000=2^99999*2 := by
    rw [show 100000=99999+1 by rfl,pow_succ]
  omega

theorem first_terms (cert : RangeOK 1350 1250000)
    (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    2048 < u 0 ∨ (v=2 ∧ u 0 ≤ 2048 ∧ 2^99999 ≤ u 1) := by
  rcases lt_or_ge 2048 (u 0) with high|low
  · exact Or.inl high
  rcases eq_or_lt_of_le hv with h|h
  · subst v;exact Or.inr ⟨rfl,low,bigPair cert hm p low⟩
  exact (low.not_gt (origin cert h hm p)).elim

end A366724.Opening
#print axioms A366724.Opening.impossible
#print axioms A366724.Opening.origin
#print axioms A366724.Opening.first_terms
