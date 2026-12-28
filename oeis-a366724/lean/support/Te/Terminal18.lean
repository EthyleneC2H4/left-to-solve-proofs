import Spacing
import CubicCap
import SevenLane

namespace A366724.Seven
open Local Arc
variable {K A k v m x : ℕ} {u : ℕ → ℕ}

theorem slow_rate (huge : 10^16 ≤ v) (vk : v ≤ K)
    (width : 130000*(K-v) ≤ v) : 11*rate K ≤ 2*v^3 := by
  have vk' : (100:ℤ)*K ≤ 101*v := by omega
  have n : (1000:ℤ) ≤ v := by omega
  have ap : (0:ℤ) ≤ K := by omega
  have eq := rate_closed (by omega : 2 ≤ K)
  unfold Quartic.Q at eq
  have sq := pow_le_pow_left₀ (by positivity) vk' 2
  have cub := pow_le_pow_left₀ (by positivity) vk' 3
  have r := mul_le_mul_of_nonneg_right n (sq_nonneg (v:ℤ))
  have s := mul_le_mul_of_nonneg_right n (Nat.cast_nonneg v)
  exact_mod_cast (show (11:ℤ)*rate K ≤ 2*(v:ℤ)^3 by linarith only [eq,sq,cub,r,s,ap,n])

theorem fine_step (huge : 10^16 ≤ v) (va : v ≤ A) (ak : A < K)
    (width : 130000*(K-v) ≤ v) (lo : start A ≤ x)
    (hi : x+(v+1)*m < start (K+1)) : 11*m ≤ 2*(K-A+1)*v^2 := by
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


theorem find_bar (huge : 10^16 ≤ v) (va : v ≤ A) (wide : 20 ≤ K-A)
    (step : 11*m ≤ 2*(K-A+1)*v^2) (pos : 1 ≤ m) :
    ∃ k n : ℕ, A+4 ≤ k ∧ k+3 < K ∧ rate k ≤ n*m ∧ n*m ≤ rate (k+1) := by
  let n := rate (A+4)/m+1
  have vp : 2 ≤ v := by omega
  have lc : rate (A+4) < n*m := (Nat.div_lt_iff_lt_mul pos).mp (Nat.lt_succ_self _)
  have uc : n*m ≤ rate (A+4)+m := by
    unfold n; rw [Nat.succ_mul]; exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _
  have grow := (slope (v:=v) (a:=A+4) (b:=K-4) (K:=K) vp (by omega)
    (by omega) (by omega)).1
  have enough : 2*m ≤ (K-4-(A+4))*v^2 := by
    have base := Nat.mul_le_mul_right (v^2)
      (show 4*(K-A+1) ≤ 11*(K-4-(A+4)) by omega)
    linarith only [step,base]
  obtain ⟨k,a,b,c,d⟩ := Lanes.bracket (by omega : A+4 ≤ K-4) lc (by omega)
  exact ⟨k,n,a,by omega,c,d⟩

theorem lean_width (high : 10^18 ≤ K) (vk : v ≤ K)
    (width : (K-v)^3 ≤ 400*K^2) : 130000*(K-v) ≤ v := by
  by_contra! bad
  have h : K < 130001*(K-v) := by omega
  have r := Nat.pow_lt_pow_left h (by decide : 3 ≠ 0)
  have small : 130001^3*400 ≤ K := le_trans (by decide +kernel) high
  have t := Nat.mul_le_mul_right (K^2) small
  have z := Nat.mul_le_mul_left (130001^3) width
  rw [mul_pow] at r
  linarith only [r,t,z]

theorem apart_large (high : 10^18 ≤ K) (va : v ≤ A) (many : 20 ≤ K-A)
    (tight : 130000*(K-v) ≤ v)
    (hm : 1 ≤ m) (p : ∀ j : ℕ, x+j*m < start K → pos v (x+j*m))
    (lo : start A ≤ x) (l : x < start (A+1)) (hi : x+(v+1)*m < start (K+1)) : False := by
  have huge : 10^16 ≤ v := by omega
  have step := fine_step huge va (by omega) tight lo hi
  obtain ⟨k,n,a,b,c,d⟩ := find_bar huge va many step hm
  have small : 700000*m ≤ k^3 := by
    have enough : 1400000*(K-A+1) ≤ 11*v := by omega
    have z := Nat.mul_le_mul_right (v^2) enough
    linarith only [z,step,Nat.pow_le_pow_left (show v ≤ k by omega) 3]
  exact transverse (by omega : 10^13 ≤ k) (by omega) small c d
    (l.trans_le (start_mono (by omega))) b hm p

theorem terminal (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (early : u (v+1) ≤ 16*v) : u (v+1) < 10^18 := by
  by_contra! high
  obtain ⟨_,va,l,r⟩ := as_pos (p 0 (by omega))
  rw [zero_mul,add_zero] at l r
  obtain ⟨_,vk,left,right⟩ := as_pos (p _ le_rfl)
  have gap := RowTest.multi hv hm p
  have width := Steep.cubic hv hm p rfl early
  have tight := lean_width high vk width
  rcases le_or_gt 20 (u (v+1)-u 0) with many|few
  · refine apart_large high va many tight hm ?_ l r right
    intro j before
    have b : j ≤ v+1 := Nat.le_of_mul_le_mul_right (by omega : j*m ≤ (v+1)*m) hm
    exact (as_pos (p j b)).1
  obtain ⟨L,g⟩ := RowTest.middle hv hm p (show u 0 < u (v+1)-1 by omega) (by omega)
  have price := RowTest.power32 g (by omega)
  have step := fine_step (by omega : 10^16 ≤ v) va (by omega) tight l right
  have cap := Nat.mul_le_mul_right (v^2) (show u (v+1)-u 0+1 ≤ 20 by omega)
  have fit := Nat.pow_le_pow_left (show v ≤ u (v+1)-1 by omega) 2
  linarith only [fit,price,step,cap,Nat.zero_le (v^2)]

end A366724.Seven
#check @A366724.Seven.terminal
#print axioms A366724.Seven.apart_large
#print axioms A366724.Seven.terminal
