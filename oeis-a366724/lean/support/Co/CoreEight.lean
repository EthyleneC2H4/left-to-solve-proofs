import RunSeven
namespace A366724.Restore
open Local RowTest
variable {k m y j : ℕ} {rev : Bool}

theorem lock8 (high : 10^17 ≤ k) (lo : k ≤ 3000000*j) (hi : 2*j ≤ k) :
    lock k rev j 8 := by
  let d : ℤ := if rev then (j:ℤ)+3*8 else k+1-j
  have l : (k:ℤ) ≤ 3000000*d := by unfold d;split <;> omega
  have h : d ≤ (k:ℤ) := by unfold d;split <;> omega
  have kup : (10:ℤ)^17 ≤ k := by omega
  have z := mul_le_mul_of_nonneg_right (show 30000000000 ≤ d-16 by omega) (show 0 ≤ d by omega)
  change barred k d 8
  exact ⟨by decide,by omega,by linarith only [z,l,h,kup],by linarith only [z,l,h,kup]⟩

theorem eighth (high : 10^17 ≤ k) (low : k^2 ≤ 300000*m) (cap : 2*m ≤ k^2) :
    ∃ j, k ≤ 3000000*j ∧ 10*(j+56) ≤ k ∧ 4*(j+56)^2 ≤ m ∧
      8*width k (j-1) < m ∧ m ≤ 8*width k j := by
  have sq := Nat.mul_le_mul_right k high
  have small : 8*k < m := by linarith only [sq,low,high]
  obtain ⟨j,hj,jk,l,r⟩ := row_choice (by omega : 100 ≤ k) small (by omega)
  have a : k ≤ 3000000*j := by
    apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < k)
    have t : width k j ≤ j*k := Nat.mul_le_mul_left _ (by omega)
    linarith only [low,r,t,Nat.zero_le (j*k)]
  have h : 6*(j-1)*k ≤ m := by
    have t := Nat.mul_le_mul_left (j-1) (show 3*k ≤ 4*(k+1-(j-1)) by omega)
    unfold width at l
    linarith only [t,l]
  have b : 12*(j-1) ≤ k := by
    apply Nat.le_of_mul_le_mul_right _ (by omega : 0 < k)
    linarith only [h,cap]
  have c := Nat.pow_le_pow_left (show j+56 ≤ 2*(j-1) by omega) 2
  have d := Nat.mul_le_mul_left (j-1) (show 4*(j-1) ≤ k by omega)
  exact ⟨j,a,by omega,by linarith only [c,d,h,Nat.zero_le ((j-1)^2)],l,r⟩

theorem sample_ban (high : 10^17 ≤ k) (low : k^2 ≤ 300000*m)
    (lo : k ≤ 3000000*j) (hi : 10*(j+56) ≤ k)
    (l : 8*width k (j-1) < m) (r : m ≤ 8*width k j)
    (ay : Local.span k j ≤ y) (by' : y ≤ Local.span k j+m)
    (g : SampleRun k m rev y (Local.span k (j+56))) : False := by
  have t := span_floor (k:=k) (j:=j) (q:=8) (by omega)
  obtain ⟨s,js,sj,sy,ys⟩ := trap (by decide : 1 ≤ 8) ay (by omega : y ≤ Local.span k (j+8))
  refine catch_seven g le_rfl (dvd_refl _) (by decide : 1 ≤ 8) (by omega) (by omega)
    (Nat.ModEq.refl y) sy ys
    (Local.span_mono k (by omega : s+6*8+1 ≤ j+56)) ?_ ?_
    (lock8 high (by omega) (by omega)) (lock8 high (by omega) (by omega))
  · intro i a c
    have h := slide (show j ≤ i by omega) (show 2*i+8 ≤ k+1 by omega)
    omega
  have u := base_width (p:=8) (q:=6*8-1) (by omega : 2 ≤ j) js (by omega) (by omega : j ≤ k)
  rw [show s+(6*8-1)=s+6*8-1 by omega] at u
  have w := Nat.mul_le_mul_right k high
  have ml : 1000000*k ≤ m := by linarith only [high,w,low]
  omega
end A366724.Restore
#print axioms A366724.Restore.eighth
#print axioms A366724.Restore.sample_ban
