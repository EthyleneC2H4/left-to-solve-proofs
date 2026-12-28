import CycData
import TwinTop
import NoTwo

namespace A366724.Rotation
open Local Arc
variable {v K x m A : ℕ} {u : ℕ → ℕ}

theorem path_cap (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (near : K ≤ 16*v) (lo : 600 ≤ K) (hi : K < 25000) :
    390*m < 8*K^3 := by
  obtain ⟨_,va,l,r⟩ := as_pos (p 0 (by omega))
  obtain ⟨_,vk,a,b⟩ := as_pos (p (v+1) le_rfl)
  have two := RowTest.multi hv hm p
  have z := (Rigid.dichotomy hv hm p).resolve_right (by omega)
  rw [← e] at vk a b two z
  have v0 : K+4 ≤ 2*v := by
    by_contra! bad
    have w := Nat.pow_le_pow_left bad.le 2
    have t := Nat.pow_le_pow_left (show 9*(K+4) ≤ 10*(K-7) by omega) 2
    linarith only [w,t,z,Nat.zero_le (v^2)]
  have t := TwoArc.total2 (r:=K-v) (K:=K) (v:=v) (by omega)
    (by omega) (by omega) (Rigid.ends hv hm p e).2
  exact cap ⟨hv,by omega,vk,t,a,b,fun i h ↦ (as_pos (p i h)).1⟩ hm lo hi v0

theorem mass (lo : 600 ≤ K) (cap : 390*m < 8*K^3)
    (half : K ≤ 2*v) (_vk : v ≤ K) (ends : Rigid.distance K v ≤ 24*(m:ℤ)) :
    3*K ≤ 4*v := by
  by_contra! bad
  have cap1 : 390*(m:ℤ) < 8*(K:ℤ)^3 := by exact_mod_cast cap
  have h := mul_nonneg (show 0 ≤ 4*((K:ℤ)-v)-K by omega)
    (show 0 ≤ 4*((K:ℤ)-v)+K-4 by omega)
  have u := mul_le_mul_of_nonneg_right
    (show 2*(K:ℤ) ≤ K+1+2*(v:ℤ) by omega)
    (show 0 ≤ ((K:ℤ)-v)*((K:ℤ)-v-1) by
      exact mul_nonneg (by omega) (by omega))
  have w := mul_le_mul_of_nonneg_left h (Int.natCast_nonneg K)
  have k := mul_le_mul_of_nonneg_right (show (600:ℤ) ≤ K by omega) (sq_nonneg (K:ℤ))
  unfold Rigid.distance at ends
  linarith only [u,w,k,cap1,ends,Int.natCast_nonneg K]

theorem eight (lo : 600 ≤ K) (cap : 390*m < 8*K^3) : 8*m < rate (K-4) := by
  have b := rate_closed (by omega : 2 ≤ K-4)
  unfold Quartic.Q at b
  rw [Nat.cast_sub (by omega : 4 ≤ K)] at b
  push_cast at b
  have cap1 : 390*(m:ℤ) < 8*(K:ℤ)^3 := by exact_mod_cast cap
  have t : (600:ℤ) ≤ K := by omega
  have k := mul_le_mul_of_nonneg_right t (sq_nonneg (K:ℤ))
  exact_mod_cast (show 8*(m:ℤ) < rate (K-4) by
    linarith only [k,b,t,cap1,sq_nonneg (K:ℤ)])

end A366724.Rotation
#check @A366724.Rotation.path_cap
#print axioms A366724.Rotation.path_cap
#print axioms A366724.Rotation.mass
#print axioms A366724.Rotation.eight
