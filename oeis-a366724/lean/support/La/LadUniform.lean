import LadLower
namespace A366724.Ladder
variable {K v x m : ℕ} {u : ℕ → ℕ}

theorem budget_long (hv : 95 ≤ v) :
    (36*(v+1)^4)^3 ≤ (2^(v-1))^2 := by
  induction v,hv using Nat.le_induction with
  | base => decide +kernel
  | succ v big ih =>
    have s : 10*(v+1+1) ≤ 11*(v+1) := by omega
    have a := Nat.pow_le_pow_left s 12
    rw [show v+1-1=v-1+1 by omega,pow_succ (2:ℕ) (v-1)]
    linarith only [a,ih,Nat.zero_le ((v+1)^12)]

theorem large (hv : 95 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) : 2^v ≤ K := by
  have b := strong hv hm p e
  have l : v+1 ≤ (v+1)^4 := Nat.le_self_pow (by decide) _
  have cost : 3*(36*(v+1)^2*(v+1)^2*2^(v-1))^3 ≤ 5*K^5 := by
    have t := Nat.pow_le_pow_left b 5
    have d := Nat.mul_le_mul_right ((2^(v-1))^3) (budget_long hv)
    linarith only [d,t,Nat.zero_le ((2^(v-1))^5)]
  have t := cost_bound (by omega) hm p e l cost
  rw [Nat.sub_add_cancel (by omega : 1 ≤ v),pile,Nat.sum_range_choose] at t
  exact t

theorem exp25 (hv : 25 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) : 2^v ≤ K := by
  rcases lt_or_ge v 95 with q|q
  · have h := interval (by omega) hm p e q
    rwa [goal,if_pos hv] at h
  exact large q hm p e

theorem exponent (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) : 2^(v-1) ≤ K := by
  rcases lt_or_ge v 25 with z|z
  · rcases lt_or_ge v 14 with q|q
    · have b := Step2048.distant hv hm p
      have t := b.2.trans_eq e.symm
      rcases le_or_gt v 12 with a|a
      · exact (Nat.pow_le_pow_right (by decide : 0 < 2) (show v-1 ≤ 11 by omega)).trans t
      have c := Bend.full_cubic (by omega) hm p e t (b.1.trans_eq e.symm)
      rw [show v=13 by omega] at c ⊢
      norm_num at c ⊢
      omega
    have h := interval q hm p e (by omega)
    rwa [goal,if_neg (by omega)] at h
  exact (Nat.pow_le_pow_right (by decide : 0 < 2) (Nat.sub_le v 1)).trans (exp25 z hm p e)

end A366724.Ladder
#check @A366724.Ladder.exponent
#check @A366724.Ladder.exp25
#print axioms A366724.Ladder.exponent
#print axioms A366724.Ladder.exp25
