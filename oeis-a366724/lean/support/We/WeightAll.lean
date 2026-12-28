import WeightApply
namespace A366724.Powers
open Trio (date)
variable {m n s i K v x D : ℕ} {u : ℕ → ℕ} {z : Fin n → ℤ}

theorem spacing (hn : 2 ≤ n) (lim : 2*n^2 ≤ v+1) :
    7 ≤ v ∧ ∃ s : ℕ, 2*n^2*s ≤ v+1 ∧ v+1 ≤ 4*n^2*s := by
  let k := 2*n^2
  let s := (v+1)/k
  have g := Nat.pow_le_pow_left hn 2
  have p : 0 < k := by unfold k;positivity
  have hp : 1 ≤ s := by
    rw [show s=(v+1)/k by rfl,Nat.le_div_iff_mul_le p,one_mul]
    exact lim
  have t : k*s ≤ v+1 := Nat.mul_div_le _ _
  have q := Nat.mod_add_div (v+1) k
  have f := Nat.mod_lt (v+1) p
  have u := Nat.le_mul_of_pos_right k hp
  have r : v+1 ≤ 2*(k*s) := by unfold s at *;omega
  refine ⟨by omega,s,t,?_⟩
  unfold k at r
  linarith only [r]

def multiplier (D : ℕ) (z : Fin n → ℤ) := 2^21*n*toll D z

theorem lift_power {A W U : ℕ} (kp : 0 < K)
    (st : W ≤ 16*A^4) (early : K^3 < 2^15*A^4)
    (f : (K^(2*n-1))^2 ≤ (n^2*U*W)^n ∨ K ≤ 2^26*(n*U)^2) :
    K^(2*n-1) ≤ (2^21*n*U*A^2)^n := by
  apply (Nat.pow_le_pow_iff_left (by decide : 2 ≠ 0)).mp
  rw [← pow_mul (2^21*n*U*A^2),Nat.mul_comm n 2,pow_mul]
  rcases f with h|h
  · apply h.trans
    apply Nat.pow_le_pow_left
    have t := Nat.mul_le_mul_left (n^2*U) st
    have u := Nat.mul_le_mul_right (n^2*A^4) (Nat.le_self_pow (by decide : 2≠0) U)
    linarith only [t,u,Nat.zero_le (n^2*U^2*A^4)]
  have t := Nat.mul_le_mul h early.le
  have j : K^4 ≤ (2^21*n*U*A^2)^2 := by
    linarith only [t,Nat.zero_le (n^2*U^2*A^4)]
  apply le_trans _ (Nat.pow_le_pow_left j n)
  rw [← pow_mul,← pow_mul]
  exact Nat.pow_le_pow_right kp (by omega)

theorem weighted (hn : 2 ≤ n) (q : Matches D z) (dp : 0 < D)
    (lim : 2*n^2 ≤ v+1) (hm : 1 ≤ m) (p : Cross.path v x m u) (last : K=u (v+1)) :
    K^(2*n-1) ≤ (multiplier D z*(u 0+2)^2)^n := by
  obtain ⟨hv,s,l,r⟩ := spacing hn lim
  obtain ⟨a,b⟩ := Step2048.distant (by omega : 2 ≤ v) hm p
  rw [← last] at a b
  have t := power_gate q dp hn (by omega) p last l r b (fun h ↦ Ladder.exp25 h hm p last)
  have h := Dyadic.high hv hm p last a
  exact lift_power (by omega) (Dyadic.first_stamp (by omega) p).le h t

theorem uniform (n : ℕ) (hn : 2 ≤ n) : ∃ C : ℕ,
    ∀ v x m (u : ℕ → ℕ), 2*n^2 ≤ v+1 → 1 ≤ m → Cross.path v x m u →
      u (v+1)^(2*n-1) ≤ (C*(u 0+2)^2)^n := by
  obtain ⟨D,dp,z,h⟩ := integral n
  exact ⟨multiplier D z,fun _ _ _ _ lim hm p ↦ weighted hn h dp lim hm p rfl⟩

end A366724.Powers
#check @A366724.Powers.uniform
#print axioms A366724.Powers.weighted
#print axioms A366724.Powers.uniform
