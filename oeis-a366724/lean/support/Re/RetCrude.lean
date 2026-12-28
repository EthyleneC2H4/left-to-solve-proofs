import RetRing
namespace A366724.Return
open Local Arc Steep
variable {v K A x m B H n k r h : ℕ}

namespace Old
variable (c : Old K v x m)
include c

theorem extra : 13*K < 25*v := by
  by_contra! h
  have u := c.half
  have t := half_edge c.big (by omega : 9*K ≤ 25*v) h
  have w := mul_le_mul_of_nonneg_left c.min_step (show (0:ℤ) ≤ (v:ℤ)+1 by positivity)
  linarith only [t,w,c.cost]

theorem gap_mass (kr : K=v+r) (rp : 1600 ≤ r) :
    r*(r-1)*K ≤ 3*m := by
  have z := c.extra
  have h := c.ends
  unfold Rigid.distance at h
  rw [show (K:ℤ)-v=r by omega] at h
  have a := mul_le_mul_of_nonneg_left (show 51*(K:ℤ) ≤ 25*((K:ℤ)+1+2*v) by omega)
    (show (0:ℤ) ≤ (r:ℤ)*(r-1:ℤ) from mul_nonneg (by omega) (by omega))
  have t := mul_le_mul_of_nonneg_right
    (show (150:ℤ) ≤ (r:ℤ)*(r-1:ℤ) by
      have p := mul_le_mul (show (1600:ℤ) ≤ r by omega) (show (1599:ℤ) ≤ r-1 by omega)
        (by decide) (by omega)
      linarith only [p]) (Int.natCast_nonneg K)
  apply Int.ofNat_le.mp
  rw [Nat.cast_mul,Nat.cast_mul,Nat.cast_sub (by omega),Nat.cast_mul]
  push_cast
  linarith only [h,a,t]

theorem crude (high : 25000 ≤ K) (kr : K=v+r) (va : v ≤ A) (ak : A < K)
    (lo : start A ≤ x) (left : x < start (A+1)) :
    r^3 ≤ 400*K^2 := by
  have vk := c.half.le
  by_contra! big
  obtain ⟨rp,h,hp,h1,h2⟩ := scale_choice (by omega : 2*r ≤ K) big
  have pos : 0 < K := by omega
  have m1 : 6*m ≤ (r+2)*K^2 := by
    have eq := c.old_cap vk
    rwa [show K-v=r by omega] at eq
  have m2 := total_short (by omega : 3000 ≤ K) vk va ak lo c.top
  have m3 := c.gap_mass kr rp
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
  have w := long_enough pos hp h2 m3 bound
  have s := window (K:=K) (H:=H) (by omega) hs (by omega) bound
  have l : x < start H := left.trans_le (start_mono hA)
  exact Ring.forbid (by omega : 3000 ≤ K) c.low c.prior c.step (by unfold H;omega)
    (by unfold H;omega : r-4 ≤ 2*(H-v-2)) l (by omega) c.last s
    (tight rp vk pos h2) (bent rp pos hs m1 h1)

end Old
end A366724.Return
#print axioms A366724.Return.Old.crude
