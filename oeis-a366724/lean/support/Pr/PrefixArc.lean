import PrefixHalf
namespace A366724.Restore
open Local Arc Steep
variable {v K x m A H B k n h r D : ℕ}

theorem old_lock (high : 3000 ≤ K) (hv : 2 ≤ v)
    (p : ∀ i, x+i*m < start K → pos v (x+i*m)) (pos : 1 ≤ m)
    (vx : v+2 ≤ B) (w : r ≤ 2*(B-v-2))
    (le : x < start B) (bk : B+2*h ≤ K) (hi : start K ≤ x+(v+1)*m)
    (s : B ≤ k) (e : k < B+2*h)
    (l : rate k ≤ n*m) (u : n*m ≤ rate (k+1))
    (small : 204*h*K^2 < 25*(v*r^2))
    (big : 4*m < h*B^2*h) : False := by
  have hole := old_avoids hv pos (fun i u ↦ p i (u.trans_le (start_mono bk))) vx w le ((start_mono bk).trans hi)
  refine obstruct (n:=n) (by omega) le.le hole pos big ?_
  intro i il
  have t : 8*rate (B+i) < 8*(n*m)+v*r^2 := by
    rcases le_or_gt (B+i) k with a|a
    · have r0 := (slope hv (by omega : v ≤ B+i) a (by omega : k ≤ K)).1
      linarith only [r0,l,small,Nat.zero_le ((k-(B+i))*v^2),Nat.zero_le (h*K^2)]
    have t := rise_bound high (by omega : 2 ≤ k) a.le (by omega)
    have z := Nat.mul_le_mul_right (K^2) (show B+i-k ≤ 2*h by omega)
    linarith only [small,t,z,l]
  refine ⟨t,?_⟩
  rcases le_or_gt (k+1) (B+i) with a|a
  · have r0 := (slope hv (by omega : v ≤ k+1) a (by omega : B+i ≤ K)).1
    linarith only [r0,u,small,Nat.zero_le ((B+i-(k+1))*v^2),Nat.zero_le (h*K^2)]
  have t := rise_bound high (by omega : 2 ≤ B+i) a.le (by omega)
  have z := Nat.mul_le_mul_right (K^2) (show k+1-(B+i) ≤ 2*h by omega)
  linarith only [small,t,z,u]

theorem old_forbid (high : 3000 ≤ K) (hv : 2 ≤ v)
    (p : ∀ i, x+i*m < start K → pos v (x+i*m)) (pos : 1 ≤ m)
    (vx : v+2 ≤ H) (w : r ≤ 2*(H-v-2))
    (le : x < start H) (hk : H+2*h ≤ K) (hi : start K ≤ x+(v+1)*m)
    (room : rate H+m ≤ rate (K-1))
    (small : 204*h*K^2 < 25*(v*r^2))
    (big : 4*m < h*H^2*h) : False := by
  let n := rate H/m+1
  have lc : rate H < n*m := (Nat.div_lt_iff_lt_mul pos).mp (Nat.lt_succ_self _)
  have uc : n*m ≤ rate H+m := by
    unfold n;rw [Nat.succ_mul];exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _
  have hp : 0 < h := by by_contra! z;rw [show h=0 by omega,zero_mul,zero_mul] at big;omega
  obtain ⟨k,a,b,c,d⟩ := Lanes.bracket (show H ≤ K-1 by omega) lc (uc.trans room)
  let B := max H (k+1-2*h)
  have lb : H ≤ B := le_max_left _ _
  have bk : B+2*h ≤ K := by unfold B;omega
  refine old_lock (B:=B) high hv p pos (by omega) (by omega : r ≤ 2*(B-v-2))
    (le.trans_le (start_mono lb)) bk hi (by unfold B;omega : B ≤ k)
    (by unfold B;omega) c d small ?_
  exact lt_of_lt_of_le big (Nat.mul_le_mul_right _
    (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left lb _)))


theorem old_long (pos : 0 < K) (_h0 : 46 ≤ h)
    (fix : 17*h*K < r*(r-1)) (g : r*(r-1)*K ≤ 16*m)
    (step : 100*m ≤ 34*(D+2)*K^2) : 2*h ≤ D := by
  have t := Nat.mul_lt_mul_of_pos_right fix pos
  have e : 1700*h < 544*(D+2) := by
    exact Nat.lt_of_mul_lt_mul_right (show 1700*h*K^2 < 544*(D+2)*K^2 by linarith only [step,g,t])
  omega


theorem old_total (wide : 1600 ≤ r) (kr : K=v+r) (small : r ≤ v)
    (top : 24*((v:ℤ)+1)*m ≤ Quartic.P (K+1)-Quartic.P v) :
    6*m ≤ (r+2)*K^2 := by
  let a : ℤ := (r:ℤ)-3
  let b : ℤ := (v:ℤ)-r
  have ap : 0 ≤ a := by unfold a;omega
  have bp : 0 ≤ b := by unfold b;omega
  have ok : Quartic.P (K+1)-Quartic.P v ≤
      4*((v:ℤ)+1)*(r+2:ℤ)*(K:ℤ)^2 := by
    unfold Quartic.P
    push_cast
    rw [show (K:ℤ)=2*a+b+6 by unfold a b;omega,show (v:ℤ)=a+b+3 by unfold a b;omega,
      show (r:ℤ)=a+3 by unfold a;omega]
    apply sub_nonneg.mp
    ring_nf
    positivity
  suffices 6*(m:ℤ) ≤ (r+2:ℤ)*(K:ℤ)^2 by exact_mod_cast this
  apply le_of_mul_le_mul_left _ (show (0:ℤ) < (v:ℤ)+1 by positivity)
  linarith only [ok,top]



theorem old_cubic (c : Before K v A x m) : (K-v)^3 ≤ 400*K^2 := by
  have high := c.high
  have vk := half c
  by_contra! big
  let r := K-v
  have va := c.va
  have ak := c.ak
  have kr : K=v+r := by unfold r;omega
  have rv : r ≤ v := by omega
  obtain ⟨rp,h,hp,h1,h2⟩ := scale_choice (by omega : 2*r ≤ K) big
  have pos : 0 < K := by omega
  have m1 := old_total rp kr rv (end_budget c).le
  have m2 := total_short (by omega : 3000 ≤ K) vk va ak c.base c.top
  have m3 : r*(r-1)*K ≤ 16*m := by
    have j : v*r^2 ≤ 8*m := gap c (by unfold r at rp;omega)
    have t := Nat.mul_le_mul (Nat.mul_le_mul_left r (Nat.sub_le r 1)) vk
    linarith only [j,t]
  let H := max (A+1) (K-r/2)
  have hA : A+1 ≤ H := le_max_left _ _
  have hs : 3*K ≤ 4*H := by unfold H;omega
  have hh : H ≤ K := by unfold H;omega
  have bound : 100*m ≤ 34*(K-H+2)*K^2 := by
    unfold H
    rcases le_total (A+1) (K-r/2) with z|z
    · rw [max_eq_right z]
      have s := Nat.mul_le_mul_right (K^2)
        (show 100*(r+2) ≤ 204*(K-(K-r/2)+2) by omega)
      linarith only [s,m1]
    rw [max_eq_left z,show K-(A+1)+2=K-A+1 by omega]
    exact m2
  have w := old_long pos hp h2 m3 bound
  have s := window (K:=K) (H:=H) (by omega) hs (by omega) bound
  have l : x < start H := c.first.trans_le (start_mono hA)
  exact old_forbid (by omega : 3000 ≤ K) c.hv c.prior c.step (by unfold H;omega)
    (by unfold H;omega : r-4 ≤ 2*(H-v-2)) l (by omega) c.last s
    (tight rp vk pos h2) (bent rp pos hs m1 h1)

theorem few (c : Before K v A x m) :
    130000*(K-v) ≤ v ∧ K-A < 20 ∧ 11*m ≤ 40*v^2 := by
  have large := c.high
  have a := c.ak
  have b := c.va
  have width := Seven.lean_width large (by omega : v ≤ K) (old_cubic c)
  have small : K-A < 20 := by
    by_contra! many
    exact Seven.apart_large large b many width c.step c.prior c.base c.first c.top
  have cost := Seven.fine_step (by omega : 10^16 ≤ v) b a width c.base c.top
  have t := Nat.mul_le_mul_right (v^2) (show K-A+1 ≤ 20 by omega)
  exact ⟨width,small,by linarith only [cost,t]⟩
end A366724.Restore
#print axioms A366724.Restore.few
