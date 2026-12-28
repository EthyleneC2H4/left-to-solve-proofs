import EndsFit
import OpenPath
import MoveSmall

namespace A366724.LastFour
open Depot
variable {v i j b k x y z t a r d m : ℕ}

theorem power (h : 2 ≤ k) : k^4 < floor24 k ∧ floor24 k < (k+1)^4 := by
  have l := Moving.Short.quartic h
  change (k:ℤ)^4 < Quartic.P k ∧ Quartic.P k < ((k:ℤ)+1)^4 at l
  rw [← cast_floor (by omega)] at l
  exact_mod_cast l

theorem close (lb : 2049 ≤ b) (bk : b ≤ k)
    (h : 2*floor24 k ≤ 3*floor24 b+9792*k) : 9*k ≤ 10*b := by
  by_contra! notclose
  have x : 1000*(b+1) ≤ 901*k := by omega
  have a := Nat.pow_le_pow_left x 4
  have c : k*2049^3 ≤ k^4 := by
    rw [show k^4=k*k^3 by ring]
    exact Nat.mul_le_mul_left k (Nat.pow_le_pow_left (lb.trans bk) 3)
  have l := (power (by omega : 2 ≤ b)).2
  have t := (power (by omega : 2 ≤ k)).1
  linarith only [h,a,c,l,t,Nat.zero_le k]

theorem box (hv : 2 ≤ v) (sv : v ≤ 16) (ij : i ≤ k) (e : Cross.located v x i) :
    floor24 i ≤ 24*(x+1) ∧ 24*(x+1) ≤ floor24 i+3264*k := by
  obtain ⟨a,b⟩ := Opening.zone hv e ij
  have t := Nat.mul_le_mul (Nat.mul_le_mul_left (12*k) sv) (show v+1 ≤ 17 by omega)
  exact ⟨a,by linarith only [b,t]⟩

theorem brackets (hv : 2 ≤ v) (sv : v ≤ 16)
    (hx : Cross.located v x t) (hy : Cross.located v (x+m) a)
    (hz : Cross.located v (x+2*m) b) (hw : Cross.located v (x+3*m) k)
    (tt : 2049 ≤ t) (ta : t < a) (ab : a < b) (bk : b < k)
    (hi : k ≤ 50000) (dr : k-b < b-a) : Frame (k-b) (b-a-(k-b)) b t := by
  have f := box hv sv (show t ≤ k by omega) hx
  have g := box hv sv (show a ≤ k by omega) hy
  have h := box hv sv bk.le hz
  have j := box hv sv le_rfl hw
  have u : 9*k ≤ 10*b := close (by omega) bk.le (by omega)
  refine ⟨by omega,by omega,tt,by omega,by unfold lower;omega,by unfold upper;omega,?_,?_,?_,?_⟩
  all_goals
    try rw [show b-(k-b+(b-a-(k-b)))=a by omega]
    rw [show b+(k-b)=k by omega]
    omega

end A366724.LastFour
#print axioms A366724.LastFour.close
#print axioms A366724.LastFour.brackets
