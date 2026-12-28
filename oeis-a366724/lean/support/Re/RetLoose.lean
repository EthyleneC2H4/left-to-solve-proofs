import RetSteep
namespace A366724.Return
open Bend
variable {x v m K k n a b c : ℕ}

theorem shift_bound (hv : 3 ≤ v) (l : 1500 ≤ k) (vk : 5*v ≤ 2*k)
    (p : Cross.located v x k) :
    root x ≤ half k+2/5 ∧ half k ≤ root x+1/100 := by
  have a := side hv p
  have cap := (Rigid.slot_cap (by omega : 2 ≤ v) p).2
  have h : (1500:ℝ) ≤ k := by exact_mod_cast l
  have vp : 0 ≤ (v:ℝ) := by positivity
  have vr : 5*(v:ℝ) ≤ 2*k := by exact_mod_cast vk
  have br : 0 ≤ (k:ℝ) := by positivity
  have ge : (stamp x:ℝ) ≤ ((k:ℝ)^2+k-7)^2+96*k-121+
      4*v*(v+1:ℝ)*(3*k+2-2*v) := by
    rw [curve] at cap
    unfold Rigid.W core at cap
    unfold stamp
    exact_mod_cast cap
  have u : ((k:ℝ)^2+k-7)^2 ≤ stamp x := by
    have b := a.1
    unfold core at b
    exact_mod_cast b
  have f : 1500 ≤ half k := by unfold half;linarith only [h]
  constructor
  · have g := mul_nonneg (sub_nonneg.mpr vr)
      (show 0 ≤ 22*(k:ℝ)^2+55*k*v-50*(v:ℝ)^2 by
        linarith only [mul_le_mul_of_nonneg_right vr vp,sq_nonneg (k:ℝ),mul_nonneg br vp])
    have t := mul_le_mul_of_nonneg_right vr br
    have j := pow_le_pow_left₀ (show (0:ℝ) ≤ 5*v by positivity) vr 2
    apply less4 (by linarith only [f])
    rw [root_pow,half]
    linarith only [g,ge,t,j,mul_le_mul_of_nonneg_left h (sq_nonneg (k:ℝ)),sq_nonneg (k:ℝ),h,vr,
      mul_le_mul_of_nonneg_left h br,show 0 ≤ (k:ℝ)^3 by positivity]
  rcases le_total (root x) (half k) with y|y
  · refine (small_error f (root_nn x) (pow_le_pow_left₀ (root_nn x) y 4) ?_).2
    rw [root_pow,half]
    linarith only [u,h,sq_nonneg (k:ℝ)]
  linarith only [y]

theorem flat_wide {A B C : ℕ} (n0 : 24 ≤ n) (mn : n*m ≤ c) (size : 5*(C+1) ≤ n^2)
    (a0 : a+2*m=c) (b0 : b+m=c)
    (aa : root a ≤ half A+2/5 ∧ half A ≤ root a+1/100)
    (bb : root b ≤ half B+2/5 ∧ half B ≤ root b+1/100)
    (cc : root c ≤ half C+2/5 ∧ half C ≤ root c+1/100) : 2*B ≤ A+C := by
  let r := step c m
  have rp : 0 ≤ r := zero_step c m
  have cap : (n:ℝ)*r ≤ 1 := climb mn
  have small : 24*r ≤ 1 :=
    (mul_le_mul_of_nonneg_right (by exact_mod_cast n0 : (24:ℝ) ≤ n) rp).trans cap
  have a' := relative a0
  have b' := relative (i:=1) (show b+1*m=c by omega)
  norm_num only [Nat.cast_one,Nat.cast_ofNat,one_mul] at a' b'
  have f := turn rp small a' b'
  by_contra! bad
  have h : (A:ℝ)+C+1 ≤ 2*(B:ℝ) :=
    by exact_mod_cast (show A+C+1 ≤ 2*B by omega)
  have g0 : 5*((C:ℝ)+1) ≤ (n:ℝ)^2 := by exact_mod_cast size
  unfold half at aa bb cc
  have g : 7 ≤ 9*root c*r^2 := by
    linarith only [f,h,aa.1,bb.2,cc.1]
  have y := pow_le_pow_left₀ (show 0 ≤ (n:ℝ)*r by positivity) cap 2
  have u := mul_le_mul_of_nonneg_right g (sq_nonneg (n:ℝ))
  have v := mul_le_mul_of_nonneg_left y (root_nn c)
  linarith only [u,v,cc.1,g0,sq_nonneg (n:ℝ)]

end A366724.Return
#print axioms A366724.Return.shift_bound
#print axioms A366724.Return.flat_wide
