import FlexWall
import TwinTop
import Short16

namespace A366724.TwoArc
open Local Arc
variable {v K x m A : ℕ} {u : ℕ → ℕ}

theorem find_bar (huge : 22000 ≤ v) (va : v ≤ A) (wide : 19 ≤ K-A)
    (step : 9*m ≤ 2*(K-A+1)*v^2) (pos : 1 ≤ m) :
    ∃ k n : ℕ, A+5 ≤ k ∧ k+5 < K ∧ rate k ≤ n*m ∧ n*m ≤ rate (k+1) := by
  let n := rate (A+5)/m+1
  have vp : 2 ≤ v := by omega
  have lc : rate (A+5) < n*m := (Nat.div_lt_iff_lt_mul pos).mp (Nat.lt_succ_self _)
  have uc : n*m ≤ rate (A+5)+m := by
    unfold n; rw [Nat.succ_mul]; exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _
  have grow := (slope (v:=v) (a:=A+5) (b:=K-5) (K:=K) vp (by omega)
    (by omega) (by omega)).1
  have enough : 2*m ≤ (K-5-(A+5))*v^2 := by
    have base := Nat.mul_le_mul_right (v^2)
      (show 4*(K-A+1) ≤ 9*(K-5-(A+5)) by omega)
    linarith only [step,base]
  obtain ⟨k,a,b,c,d⟩ := Lanes.bracket (by omega : A+5 ≤ K-5) lc (by omega)
  exact ⟨k,n,a,by omega,c,d⟩


theorem stage_step (step : 200*m ≤ 37*(K-A+1)*K^2)
    (large : 11*K ≤ 12*v) : 9*m ≤ 2*(K-A+1)*v^2 := by
  have g := Nat.mul_le_mul_left (K-A+1) (Nat.pow_le_pow_left large 2)
  linarith only [step,g,Nat.zero_le ((K-A+1)*v^2)]

theorem short_step (step : 200*m ≤ 37*(K-A+1)*K^2)
    (high : 25000 ≤ K) (few : K-A < 19) : 4*m < 15*(K-1)^2 := by
  have r := Nat.mul_le_mul_right (K^2) (show K-A+1 ≤ 19 by omega)
  have f := Nat.pow_le_pow_left (show 99*K ≤ 100*(K-1) by omega) 2
  linarith only [step,r,f,show 0 < K^2 by positivity]

theorem terminal (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (early : u (v+1) ≤ 16*v) : u (v+1) < 25000 := by
  by_contra! high
  let K := u (v+1)
  have hk : 25000 ≤ K := high
  obtain ⟨_,va,l,r⟩ := as_pos (p 0 (by omega))
  rw [zero_mul,add_zero] at l r
  obtain ⟨_,vk,last,right⟩ := as_pos (p (v+1) le_rfl)
  have gap : u 0+2 ≤ K := RowTest.multi hv hm p
  have q := ratio high vk (sharp high hv hm p rfl early)
  have z : 11*K ≤ 12*v := by unfold K;omega
  have lg : 22000 ≤ v := by omega
  have base := budget (by omega : 3000 ≤ K) z va (by omega) l right
  rcases le_or_gt 19 (K-u 0) with many|few
  · obtain ⟨k,n,ka,kb,cl,cu⟩ := find_bar lg va many (stage_step base z) hm
    have total := total2 (K:=K) (v:=v) (r:=K-v) (by omega) (by omega) (by omega)
      (Rigid.ends hv hm p rfl).2
    have sm := size high vk q total
    refine Flex.stop (v:=v) (k:=k) (K:=K) (by omega) (by omega) (sm.trans (Nat.pow_le_pow_left
      (show v ≤ k by omega) 3)) cl cu (r.trans_le (start_mono (by omega))) kb hm ?_
    intro j before
    unfold K at before
    have h : j ≤ v+1 := Nat.le_of_mul_le_mul_right (by omega : j*m ≤ (v+1)*m) hm
    exact (as_pos (p j h)).1
  obtain ⟨L,g⟩ := RowTest.middle hv hm p (show u 0 < K-1 by omega) (by unfold K;omega)
  have price := RowTest.strong g (by omega)
  exact Short16.mini g.grid g.full (by omega)
    (by linarith only [price,Nat.zero_le ((K-1)^2)]) (short_step base high few)

end A366724.TwoArc
#check @A366724.TwoArc.terminal
#print axioms A366724.TwoArc.find_bar
#print axioms A366724.TwoArc.terminal
