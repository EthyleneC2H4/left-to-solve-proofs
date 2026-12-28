import ArcRigidity
namespace A366724.Steep
open Local Arc
variable {v K A x H m r : ℕ} {u : ℕ → ℕ}

theorem total (wide : 1600 ≤ r) (kr : K=v+r) (small : r ≤ v)
    (top : 24*((v:ℤ)+1)*m ≤ Quartic.P K+Rigid.W v K-Quartic.P v) :
    6*m ≤ (r+2)*K^2 := by
  let a : ℤ := (r:ℤ)-2
  let b : ℤ := (v:ℤ)-r
  have ap : 0 ≤ a := by unfold a;omega
  have bp : 0 ≤ b := by unfold b;omega
  have ok : Quartic.P K+Rigid.W v K-Quartic.P v ≤
      4*((v:ℤ)+1)*(r+2:ℤ)*(K:ℤ)^2 := by
    unfold Quartic.P Rigid.W
    rw [show (K:ℤ)=2*a+b+4 by unfold a b;omega,show (v:ℤ)=a+b+2 by unfold a b;omega,
      show (r:ℤ)=a+2 by unfold a;omega]
    apply sub_nonneg.mp
    ring_nf
    positivity
  suffices 6*(m:ℤ) ≤ (r+2:ℤ)*(K:ℤ)^2 by exact_mod_cast this
  apply le_of_mul_le_mul_left _ (show (0:ℤ) < (v:ℤ)+1 by positivity)
  linarith only [ok,top]

theorem total_short (large : 3000 ≤ K) (vk : K ≤ 2*v) (va : v ≤ A) (ak : A < K)
    (lo : start A ≤ x) (hi : x+(v+1)*m < start (K+1)) :
    100*m ≤ 34*(K-A+1)*K^2 := by
  have h (d j : ℕ) (j0 : 2 ≤ j) (cap : j+d ≤ K+1) :
      start (j+d) ≤ start j+d*rate K := by
    induction d with
    | zero => simp
    | succ d ih =>
      specialize ih (by omega)
      have t := slope (v:=2) (K:=K) (a:=j+d) (b:=K) (by decide) (by omega)
        (by omega) le_rfl
      rw [← Nat.add_assoc,inc_start (by omega : 2 ≤ j+d),Nat.succ_mul]
      omega
  have e := h (K-A+1) A (by omega) (by omega)
  rw [show A+(K-A+1)=K+1 by omega] at e
  have rem : v*m ≤ (K-A+1)*rate K := by rw [Nat.succ_mul] at hi;omega
  have rc : 100*rate K ≤ 17*K^3 := by
    have a := rate_closed (by omega : 2 ≤ K)
    have b := mul_le_mul_of_nonneg_right (show (3000:ℤ) ≤ K by omega) (sq_nonneg (K:ℤ))
    unfold Quartic.Q at a
    exact_mod_cast (show 100*(rate K:ℤ) ≤ 17*(K:ℤ)^3 by
      linarith only [a,b,show (3000:ℤ) ≤ K by omega,sq_nonneg (K:ℤ)])
  apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < K)
  linarith only [rem,Nat.mul_le_mul_left (K-A+1) rc,Nat.mul_le_mul_right m vk]

theorem lower_m (small : r ≤ v) (kr : K=v+r) (top : 1600 ≤ r)
    (h : Rigid.distance K v ≤ 24*(m:ℤ)) :
    r*(r-1)*K ≤ 3*m := by
  unfold Rigid.distance at h
  rw [show (K:ℤ)-v=r by omega] at h
  have a := mul_le_mul_of_nonneg_left (show 2*(K:ℤ) ≤ (K:ℤ)+1+2*v by omega)
    (show (0:ℤ) ≤ (r:ℤ)*(r-1:ℤ) from mul_nonneg (by omega) (by omega))
  apply Int.ofNat_le.mp
  rw [Nat.cast_mul,Nat.cast_mul,Nat.cast_sub (by omega),Nat.cast_mul]
  push_cast
  linarith only [h,a]

end A366724.Steep
#print axioms A366724.Steep.total
