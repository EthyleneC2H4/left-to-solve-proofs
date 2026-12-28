import SoundBefore
namespace A366724.Restore
open RowTest Local Orbit
variable {K v x m k H : ℕ}

theorem old_stop (c : Before (k+1) v k x m)
    (past : x+((v+2)/2)*m < start (k+1)) (low : v^2 < 65536*m) : False := by
  have e := c.high
  have hi := half c
  have cap := (last_only c).2
  have step := c.step
  have vk := c.va
  have kp : 10^17 ≤ k := by omega
  have small : k^2 ≤ 300000*m := by
    linarith only [low,Nat.pow_le_pow_left (show k ≤ 2*v by omega) 2,Nat.zero_le m]
  obtain ⟨j,d,u,size,l,r⟩ := eighth kp small cap
  let Q := start k+Local.span k (k+1)-(x+(k-v))
  have q0 := start_step k (by omega)
  have span : Local.span k (k+1) = Local.span k k+k := by
    rw [span_step,show k+1-k=1 by omega,mul_one]
  have q : x+(k-v)+Q = start k+Local.span k (k+1) := by unfold Q;omega
  have t : Local.span k (j+56) ≤ Q := by
    have uq := Nat.mul_le_mul_right m (show v ≤ 2*((v+2)/2) by omega)
    rw [mul_assoc] at uq
    have gv : v*m ≤ 2*Q := by omega
    have mid := small_area (show 2 ≤ j+56 by omega) (show j+56 ≤ k+1 by omega) le_rfl
    have sz := Nat.mul_le_mul size (show k ≤ 2*v by omega)
    linarith only [sz,mid,gv,Nat.zero_le Q]
  have yL := (Local.span_mono k (show j ≤ j+56 by omega)).trans t
  obtain ⟨y,ay,yx,co⟩ := next_hit step yL
  refine sample_ban (rev:=true) kp small d u l r ay yx.le ?_
  intro z yz zt modz
  have kj := Local.span_ge_k (k:=k) (show 2 ≤ j by omega)
  obtain ⟨p,pe,pp⟩ := toward c vk (y:=z) q (zt.trans t) (modz.trans co) (by omega)
  have cut := c.base
  exact pass_of c.hv vk pp (by simp only [orient,↓reduceIte];omega)

theorem speed_up (_big : 10^17 ≤ K) (step : 1 ≤ m) (hi : 2*m ≤ K^2) :
    ∃ D, m ≤ D ∧ m ∣ D ∧ K^2 ≤ 300000*D ∧ 2*D ≤ K^2 := by
  by_cases h : K^2 ≤ 300000*m
  · exact ⟨m,le_rfl,dvd_refl _,h,hi⟩
  let n := (K^2/300000)/m+1
  have a : K^2/300000 < n*m := (Nat.div_lt_iff_lt_mul step).mp (Nat.lt_succ_self _)
  have b : n*m ≤ K^2/300000+m := by
    unfold n;rw [Nat.succ_mul];exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _
  exact ⟨n*m,by omega,dvd_mul_left _ _,by omega,by omega⟩

theorem new_stop (big : 10^17 ≤ K) (hv : 2 ≤ v) (vk : v ≤ K) (close : K ≤ 2*v)
    (step : 1 ≤ m) (hi : 2*m ≤ K^2) (tiny : 16*H^2 < K)
    (sample : Samples v m (start K+Local.span K (H+3)) (start K+Local.span K (v/4))) :
    False := by
  obtain ⟨D,md,div,low,top⟩ := speed_up big step hi
  obtain ⟨j,d,u,_,l,r⟩ := eighth big low top
  have a : H+4 ≤ j := by
    by_contra! le
    have w := Nat.pow_le_pow_left (show K ≤ 3000000*(H+4) by omega) 2
    have h := Nat.mul_le_mul_right K big
    have g : H ≤ H^2 := Nat.le_self_pow (by decide) _
    linarith only [w,h,g,big,tiny,Nat.zero_le H]
  let W := start K+Local.span K j-(K-v)
  have tr := Local.span_mono K (show H+4 ≤ j by omega)
  rw [span_step K (H+3)] at tr
  have jh := Nat.mul_le_mul (show 2 ≤ H+3 by omega)
    (show K/2+1 ≤ K+1-(H+3) by omega)
  have p : start K+Local.span K (H+3) ≤ W := by unfold W;omega
  obtain ⟨z,zy,zu,h⟩ := sample W p
  let y := z+(K-v)-start K
  have ya : Local.span K j ≤ y := by unfold y W at *;omega
  have yb : y ≤ Local.span K j+D := by unfold y W at *;omega
  have ye : z+(K-v)=start K+y := by unfold y; omega
  refine sample_ban (rev:=false) big low d u l r ya yb ?_
  intro t yt cap eq
  have reach := Local.span_mono K (show j+56 ≤ v/4 by omega)
  obtain ⟨i,im⟩ := div.trans ((Nat.modEq_iff_dvd' yt).mp eq.symm)
  rw [mul_comm] at im
  exact pass_of hv vk (h i (by omega)) (by simp only [orient,Bool.false_eq_true,↓reduceIte];omega)
end A366724.Restore
#print axioms A366724.Restore.old_stop
#print axioms A366724.Restore.new_stop
