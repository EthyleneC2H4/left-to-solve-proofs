import Scale400
import ArcPressure
namespace A366724.Steep
open Local Arc
variable {K H m k : ℕ}

theorem window (high : 3000 ≤ K) (hs : 3*K ≤ 4*H) (hk : H+92 ≤ K)
    (step : 100*m ≤ 34*(K-H+2)*K^2) :
    rate H+m ≤ rate (K-1) := by
  let k := K-1
  have e : k+1=K := by unfold k;omega
  have kb : (99:ℤ)*K ≤ 100*k := by omega
  have hb : (3:ℤ)*K ≤ 4*H := by omega
  have k2 := pow_le_pow_left₀ (by positivity) kb 2
  have h2 := pow_le_pow_left₀ (by positivity) hb 2
  have kh := mul_le_mul kb hb (by positivity) (by positivity)
  have d : 9*(K:ℤ)^2 ≤
      4*((k:ℤ)^2+k*(H:ℤ)+(H:ℤ)^2+3*(k+H:ℤ)-4) := by
    linarith only [k2,h2,kh,sq_nonneg (K:ℤ),show (1:ℤ) ≤ k+H-1 by omega]
  have a := rate_closed (show 2 ≤ H by omega)
  have b := rate_closed (show 2 ≤ k by omega)
  unfold Quartic.Q at a b
  have p := mul_le_mul_of_nonneg_left d (show (0:ℤ) ≤ (k:ℤ)-H by omega)
  have z : 100*(m:ℤ) ≤ 34*((k:ℤ)-H+3)*(K:ℤ)^2 := by
    have w := Int.ofNat_le.mpr step
    push_cast [Nat.cast_sub (show H ≤ K by omega)] at w
    rw [show (k:ℤ)-H+3=(K:ℤ)-H+2 by omega]
    exact w
  have t := mul_le_mul_of_nonneg_right
    (show (816:ℤ)*((k:ℤ)-H+3) ≤ 900*((k:ℤ)-H) by omega) (sq_nonneg (K:ℤ))
  change rate H+m ≤ rate k
  exact_mod_cast (show (rate H:ℤ)+m ≤ rate k by linarith only [a,b,z,t,p])

theorem cubic {v x : ℕ} {u : ℕ → ℕ} (hv : 2 ≤ v) (hm : 1 ≤ m)
    (p : Cross.path v x m u) (e : K=u (v+1)) (cut : K ≤ 16*v) :
    (K-v)^3 ≤ 400*K^2 := by
  have high := (Merged.after_70 hv hm p).2
  have root := (Rigid.dichotomy hv hm p).resolve_right (by omega)
  rw [← e] at root high
  have vk : K ≤ 2*v := by
    by_contra! bad
    have f : 9*K ≤ 10*(K-7) := by omega
    have t := Nat.pow_le_pow_left f 2
    have s := Nat.pow_le_pow_left bad.le 2
    linarith only [root,t,s,Nat.zero_le (v^2)]
  by_contra! big
  let r := K-v
  let A := u 0
  have a := as_pos (p 0 (by omega))
  rw [zero_mul,add_zero] at a
  have b := as_pos (p _ le_rfl)
  rw [← e] at b
  have va : v ≤ A := a.2.1
  have ak : A < K := e.symm ▸ Cross.mixed hv hm p
  have kr : K=v+r := by unfold r;omega
  have rv : r ≤ v := by omega
  obtain ⟨rp,h,hp,h1,h2⟩ := scale_choice (by omega : 2*r ≤ K) big
  obtain ⟨g,c⟩ := Rigid.ends hv hm p e
  have pos : 0 < K := by omega
  have m1 := total rp kr rv c
  have m2 := total_short (by omega : 3000 ≤ K) vk va ak a.2.2.1 b.2.2.2
  have m3 := lower_m rv kr rp g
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
  have l : x < start H := a.2.2.2.trans_le (start_mono hA)
  have f : Local.line v x m := fun i il ↦ (as_pos (p i il)).1
  exact forbid (by omega : 3000 ≤ K) hv f hm (by unfold H;omega)
    (by unfold H;omega : r-4 ≤ 2*(H-v-2)) l (by omega) b.2.2.1 s
    (tight rp vk pos h2) (bent rp pos hs m1 h1)

end A366724.Steep
#check @A366724.Steep.cubic
#print axioms A366724.Steep.cubic
