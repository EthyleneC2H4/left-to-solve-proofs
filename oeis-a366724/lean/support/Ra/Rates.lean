import R2Now
namespace A366724.Lanes
open Local A366724.Arc

variable {v A K x m n : ℕ}

theorem narrow_width (huge : 10^140 ≤ v) (_vk : v ≤ K)
    (width : (K-v)^5 ≤ 2^96*v^4) : 10^22*(K-v) ≤ v := by
  by_contra! bad
  have hi := Nat.pow_lt_pow_left bad (by decide : (5:ℕ) ≠ 0)
  have sm : ((10:ℕ)^22)^5*2^96 ≤ v := le_trans (by decide +kernel) huge
  have l := Nat.mul_le_mul_right (v^4) sm
  have r := Nat.mul_le_mul_left (((10:ℕ)^22)^5) width
  rw [mul_pow] at hi
  linarith only [hi,l,r]

theorem slow_rate (huge : 10^140 ≤ v) (vk : v ≤ K)
    (width : 10^22*(K-v) ≤ v) : 5*rate K ≤ v^3 := by
  have vk' : (100:ℤ)*K ≤ 101*v := by omega
  have n : (1000:ℤ) ≤ v := by omega
  have ap : (0:ℤ) ≤ K := by omega
  have eq := rate_closed (by omega : 2 ≤ K)
  unfold Quartic.Q at eq
  have sq := pow_le_pow_left₀ (by positivity) vk' 2
  have cub := pow_le_pow_left₀ (by positivity) vk' 3
  have r := mul_le_mul_of_nonneg_right n (sq_nonneg (v:ℤ))
  have s := mul_le_mul_of_nonneg_right n (Nat.cast_nonneg v)
  exact_mod_cast (show (5:ℤ)*rate K ≤ (v:ℤ)^3 by linarith only [eq,sq,cub,r,s,ap,n])

theorem fine_step (huge : 10^140 ≤ v) (va : v ≤ A) (ak : A < K)
    (width : 10^22*(K-v) ≤ v) (lo : start A ≤ x)
    (hi : x+(v+1)*m < start (K+1)) : 5*m ≤ (K-A+1)*v^2 := by
  have h (d j : ℕ) (j0 : 2 ≤ j) (cap : j+d ≤ K+1) :
      start (j+d) ≤ start j+d*rate K := by
    induction d with
    | zero => simp
    | succ d ih =>
      have pre := ih (by omega)
      have mono : rate (j+d) ≤ rate K := by
        have e := slope (v:=2) (K:=K) (a:=j+d) (b:=K) (by decide) (by omega)
          (by omega) (by omega)
        omega
      rw [← Nat.add_assoc,inc_start (by omega : 2 ≤ j+d),Nat.succ_mul]
      omega
  have e := h (K-A+1) A (by omega) (by omega)
  rw [show A+(K-A+1)=K+1 by omega] at e
  have small : v*m ≤ (K-A+1)*rate K := by rw [Nat.succ_mul] at hi; omega
  apply Nat.le_of_mul_le_mul_right _ (show 0 < v by omega)
  linarith only [Nat.mul_le_mul_left (K-A+1) (slow_rate huge (by omega) width),small]

theorem bracket {a b k : ℕ} (ab : a ≤ b)
    (lo : rate a < k) (hi : k ≤ rate b) :
    ∃ j, a ≤ j ∧ j < b ∧ rate j ≤ k ∧ k ≤ rate (j+1) := by
  induction b,ab using Nat.le_induction with
  | base => omega
  | succ j l ih =>
    rcases le_or_gt k (rate j) with small|large
    · obtain ⟨r,c,d,e,f⟩ := ih small
      exact ⟨r,c,by omega,e,f⟩
    exact ⟨j,l,by omega,large.le,hi⟩

theorem choose_lane (huge : 10^140 ≤ v) (va : v ≤ A) (wide : 10000 ≤ K-A)
    (step : 5*m ≤ (K-A+1)*v^2) (pos : 1 ≤ m) :
    ∃ k n : ℕ, A < k ∧ k+1024 < K ∧ 1 ≤ n ∧ rate k ≤ n*m ∧ n*m ≤ rate (k+1) := by
  let n := rate (A+1)/m+1
  have vp : 2 ≤ v := by omega
  have lc : rate (A+1) < n*m := (Nat.div_lt_iff_lt_mul pos).mp (Nat.lt_succ_self _)
  have uc : n*m ≤ rate (A+1)+m := by
    unfold n; rw [Nat.succ_mul]; exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _
  have grow := (slope (v:=v) (a:=A+1) (b:=K-1024) (K:=K) vp (by omega)
    (by omega) (by omega)).1
  have enough : 2*m ≤ (K-1024-(A+1))*v^2 := by
    have base := Nat.mul_le_mul_right (v^2)
      (show 2*(K-A+1) ≤ 5*(K-1024-(A+1)) by omega)
    linarith only [step,base]
  obtain ⟨k,a,b,c,d⟩ := bracket (by omega : A+1 ≤ K-1024) lc (by omega)
  exact ⟨k,n,a,by omega,Nat.succ_pos _,c,d⟩

end A366724.Lanes
#print axioms A366724.Lanes.narrow_width
#print axioms A366724.Lanes.fine_step
#print axioms A366724.Lanes.choose_lane
