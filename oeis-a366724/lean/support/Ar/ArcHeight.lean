import ArcScale
namespace A366724.Symmetric
open Local Arc Steep
variable {v K x m A H h r : ℕ}

theorem shorter (large : 3000 ≤ K) (vk : 11*K ≤ 12*v) (va : v ≤ A) (ak : A < K)
    (lo : start A ≤ x) (hi : x+(v+1)*m < start (K+1)) :
    5*m ≤ (K-A+1)*K^2 := by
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

theorem room (kp : 3000 ≤ K) (wp : 23*K ≤ 24*H) (hp : 100 ≤ h)
    (hk : H+8*h ≤ K) (step : 100*m ≤ 34*(K-H+2)*K^2) :
    rate (H+h) + m ≤ rate (K-h) := by
  have a := (slope (v:=H) (K:=K) (a:=H+h) (b:=K-h)
    (by omega) (by omega) (by omega) (by omega)).1
  have b := Nat.pow_le_pow_left wp 2
  have c := Nat.mul_le_mul_right (K-h-(H+h)) b
  have d := Nat.mul_le_mul_right (K^2)
    (show 3*(K-H+2) ≤ 4*(K-h-(H+h)) + 6 by omega)
  have f := Nat.mul_le_mul_right (K^2) (show 600 ≤ K-h-(H+h) by omega)
  linarith only [step,a,c,d,f,Nat.zero_le (K^2)]

theorem tighten (large : 1000000 ≤ K) (hv : 2 ≤ v)
    (p : line v x m) (pos : 1 ≤ m) (va : v ≤ A) (ak : A < K)
    (kr : K=v+r) (prev : r^3 ≤ 400*K^2)
    (lo : start A ≤ x) (left : x < start (A+1))
    (hi : start K ≤ x+(v+1)*m) (top : x+(v+1)*m < start (K+1))
    (m1 : 6*m ≤ (r+2)*K^2)
    (m3 : r*(r-1)*K ≤ 3*m) : r^3 ≤ 25*K^2 := by
  by_contra! big
  have kp : 0 < K := by omega
  have slim := narrow large prev
  have vk : 11*K ≤ 12*v := by omega
  obtain ⟨rp,h,hp,hr,h1,h2⟩ := scale large big
  have step := shorter (by omega) vk va ak lo top
  have reach := space rp hp kp h2 m3 step
  let H := max (A+1) (K-r/2)
  have a : A+1 ≤ H := le_max_left _ _
  have b : K-r/2 ≤ H := le_max_right _ _
  have hs : 23*K ≤ 24*H := by omega
  have hk : H+8*h ≤ K := by unfold H;omega
  have cap : 100*m ≤ 34*(K-H+2)*K^2 := by
    unfold H
    rcases le_total (A+1) (K-r/2) with z|z
    · rw [max_eq_right z]
      have s := Nat.mul_le_mul_right (K^2)
        (show 100*(r+2) ≤ 204*(K-(K-r/2)+2) by omega)
      linarith only [s,m1]
    rw [max_eq_left z,show K-(A+1)+2=K-A+1 by omega]
    linarith only [step,Nat.zero_le ((K-A+1)*K^2)]
  exact blocks (by omega : 3000 ≤ K) hv p pos (by omega : v+2 ≤ H)
    (by omega : r-4 ≤ 2*(H-v-2)) (left.trans_le (start_mono a)) (by omega) hi
    (room (by omega) hs hp hk cap) (inside rp vk kp h2) (bend rp kp hs m1 h1)

end A366724.Symmetric
#print axioms A366724.Symmetric.tighten
