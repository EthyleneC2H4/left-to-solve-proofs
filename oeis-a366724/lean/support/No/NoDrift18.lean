import RunSides

namespace A366724.Restore
open Orbit Local
variable {s : ℕ → ℕ} {R : ℕ → ℕ → ℕ} {k H v x m z : ℕ}

theorem cross_cut (c : Crossing s k v x m z) (p : Phase s R k (start k) z H)
    (u : Straight s (start k) z k v) (early : k ≤ 16*v)
    (small : 16*H^2 < k) : k < 10^18 := by
  by_contra! large
  have old : pos v x := by simpa using c.prior (i:=0) (by simpa using c.first)
  have hv := c.low
  obtain ⟨a,va,base,top⟩ : ∃ a, v ≤ a ∧ start a ≤ x ∧ x < start (a+1) := by
    rcases old with ⟨_,e⟩|⟨a,o,ha,e,t⟩
    · omega
    obtain ⟨_,av,lim⟩ := in_phase ha t
    exact ⟨a,av,by omega,by omega⟩
  have ak : a < k := by
    by_contra! no
    have b := start_mono no
    have := c.first
    omega
  have data : Before k v a x m := ⟨large,hv,c.step,va,ak,early,base,top,
    c.last.trans_eq c.endEq.symm,c.endEq.trans_lt c.top,fun i h ↦ c.prior h⟩
  obtain ⟨eq,cap⟩ := last_only data
  have hi := half data
  have vk := c.vk
  have h : H+3 ≤ v/4 := by
    by_contra! bad
    have r := Nat.pow_le_pow_left (show k ≤ 8*(H+3) by omega) 2
    have q := Nat.mul_le_mul_right k large
    have e : H ≤ H^2 := Nat.le_self_pow (by decide) _
    linarith only [r,q,e,small,large,Nat.zero_le H]
  rcases lt_or_ge (x+((v+2)/2)*m) (start k) with past|rest
  · have b := c.step_size p (by omega)
    have low := c.old_lower (by omega) past (by omega)
    subst k
    exact old_stop data past low
  have reach := c.rich p u rest h
  exact new_stop (by omega : 10^17 ≤ k) hv (by omega) hi c.step
    (cap.trans (Nat.pow_le_pow_left ak.le 2)) small reach

theorem safe_cut : UniversalCut (10^18) := by
  refine ⟨by decide +kernel,?_⟩
  intro s R k H v x m z c p u early small
  exact cross_cut c p u early small

theorem both : CommonCut (10^18) := ⟨safe_cut,Fast.confined18⟩

theorem first_failure {t : ℕ} (ok : safe t) (bad : ¬safe (t+1)) (late : start (10^18) ≤ t) :
    ∃ k, 10^18 ≤ k ∧ SkipData k (word t) t ∧ Early k :=
  late_failure safe_cut ok bad late
end A366724.Restore
#check @A366724.Restore.both
#check @A366724.Restore.first_failure
#print axioms A366724.Restore.safe_cut
#print axioms A366724.Restore.both
#print axioms A366724.Restore.first_failure
