import ArcHeight
namespace A366724.TwoArc
open Local Arc Steep
variable {v K x m A H h r : ℕ}
theorem cost (large : 3000 ≤ K) (vk : 37*K ≤ 50*v) (va : v ≤ A) (ak : A < K)
    (lo : start A ≤ x) (hi : x+(v+1)*m < start (K+1)) :
    4*m ≤ (K-A+1)*K^2 := by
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
  linarith only [rem,Nat.mul_le_mul_left (K-A+1) rc,Nat.mul_le_mul_right m vk,Nat.zero_le ((K-A+1)*K^3)]


theorem choose (huge : 25000 ≤ K) (big : 14*K^2 < r^3) :
    2060 ≤ r ∧ ∃ h, 45 ≤ h ∧ 45*h ≤ r ∧ 9*r ≤ 10*h^2 ∧ h^2 ≤ r := by
  have rp : 2060 ≤ r := by
    by_contra! small
    have a := Nat.pow_le_pow_left small.le 3
    have b := Nat.pow_le_pow_left huge 2
    norm_num at a b
    omega
  let h := Nat.sqrt r
  have hp : 45 ≤ h := Nat.le_sqrt'.mpr (by norm_num;omega)
  have u : h^2 ≤ r := Nat.le_sqrt'.mp (show h ≤ Nat.sqrt r from le_rfl)
  have w : r < (h+1)^2 := Nat.sqrt_lt'.mp (Nat.lt_succ_self h)
  have z : 45*h ≤ h^2 := by simpa [sq] using Nat.mul_le_mul_right h hp
  exact ⟨rp,h,hp,by omega,by linarith only [z,w,hp],u⟩

theorem long (_hp : 45 ≤ h) (rp : 2060 ≤ r) (pos : 0 < K)
    (fix : 372*h*K < 100*r^2) (g : r*(r-1)*K ≤ 3*m)
    (step : 4*m ≤ (K-A+1)*K^2) : 49*h ≤ 10*(K-A+1) := by
  have w : 99*r^2 ≤ 100*r*(r-1) := by
    have u := Nat.mul_le_mul_left r (show 99*r ≤ 100*(r-1) by omega)
    linarith only [u]
  apply Nat.le_of_mul_le_mul_right _ (pow_pos pos 2)
  have t := Nat.mul_lt_mul_of_pos_right fix pos
  linarith only [t,Nat.mul_le_mul_right K w,g,step,Nat.zero_le (h*K^2)]

theorem longer (rp : 2060 ≤ r) (pos : 0 < K) (fix : 8*h*K < r^2)
    (g : r*(r-1)*K ≤ 3*m) (step : 4*m ≤ (K-A+1)*K^2) :
    10*h ≤ K-A+1 := by
  have w : 99*r^2 ≤ 100*r*(r-1) := by
    have u := Nat.mul_le_mul_left r (show 99*r ≤ 100*(r-1) by omega)
    linarith only [u]
  apply Nat.le_of_mul_le_mul_right _ (pow_pos pos 2)
  have t := Nat.mul_lt_mul_of_pos_right fix pos
  linarith only [t,Nat.mul_le_mul_right K w,g,step,Nat.zero_le (h*K^2)]

theorem bend (rp : 2060 ≤ r) (kp : 0 < K)
    (c : 3*K^2 ≤ 4*H^2) (cover : 6*m ≤ (r+2)*K^2) (scale : 9*r ≤ 10*h^2) :
    4*m < h*H^2*h := by
  have t := Nat.mul_le_mul scale c
  have u := Nat.mul_le_mul_right (K^2) rp
  linarith only [cover,t,u,show 0 < K^2 by positivity]

theorem enough (h0 : 2 ≤ H) (hk : H+2*h ≤ K)
    (bound : 2*m ≤ (K-h-(H+h))*H^2) : rate (H+h)+m ≤ rate (K-h) := by
  have s := (slope (v:=H) (K:=K) (a:=H+h) (b:=K-h) h0 (by omega) (by omega) (by omega)).1
  omega

end A366724.TwoArc
#print axioms A366724.TwoArc.choose
#print axioms A366724.TwoArc.bend
