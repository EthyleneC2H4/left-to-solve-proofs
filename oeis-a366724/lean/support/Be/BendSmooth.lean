import BendRise
namespace A366724.Bend
variable {x v m K k n a b c : ℕ} {r : ℝ}

theorem slow (rp : 0 ≤ r) (small : 24*r ≤ 1) :
    40*(2*upper r-lower (2*r)-1) ≤ 9*r^2 := by
  have z (j : ℕ) := mul_le_mul_of_nonneg_right small (pow_nonneg rp j)
  unfold lower upper
  linarith only [z 2,z 3,z 4,sq_nonneg r]

theorem turn (rp : 0 ≤ r) (small : 24*r ≤ 1)
    (a0 : (stamp a:ℝ)=stamp c*(1-2*r))
    (b0 : (stamp b:ℝ)=stamp c*(1-r)) :
    40*(2*root b-root a-root c) ≤ 9*root c*r^2 := by
  have u := (quarter_scale a c (2*r) (by positivity) (by linarith only [small]) a0).1
  have v := (quarter_scale b c _ rp (by linarith only [small]) b0).2
  have z := mul_le_mul_of_nonneg_left (slow rp small) (root_nn c)
  linarith only [u,v,z]

theorem either_side (l : 2048 ≤ K) (late : 16*v < K) (hv : 3 ≤ v)
    (hk : 4*K ≤ 5*k) (p : Cross.located v x k) :
    root x ≤ half k+1/10 ∧ half k ≤ root x+1/100 := by
  have a := side hv p
  have h := Int.ofNat_le.mpr (Nat.mul_le_mul (show 12*v ≤ k by omega)
    (show 12*(v+1) ≤ k by omega))
  have z : 12*(v:ℝ)*(12*(v+1)) ≤ (k:ℝ)^2 := by
    rw [sq]
    exact_mod_cast h
  have d := mul_le_mul_of_nonneg_left z (by positivity : (0:ℝ) ≤ k)
  have high : (1500:ℝ) ≤ k := by exact_mod_cast (show 1500 ≤ k by omega)
  have t : (stamp x:ℝ) ≤ ((k:ℝ)^2+k-7)^2+(96+12*(v:ℝ)*(v+1))*k := by
    have b := a.2
    unfold core err at b
    push_cast at b
    exact_mod_cast b
  have u : ((k:ℝ)^2+k-7)^2 ≤ stamp x := by
    have b := a.1
    unfold core at b
    exact_mod_cast b
  have f : 1500 ≤ half k := by unfold half;linarith only [high]
  constructor
  · apply less4 (by linarith only [f])
    rw [root_pow,half]
    linarith only [d,t,mul_le_mul_of_nonneg_left high (sq_nonneg (k:ℝ)),sq_nonneg (k:ℝ),high,
      mul_le_mul_of_nonneg_left high (by positivity : (0:ℝ) ≤ k)]
  rcases le_total (root x) (half k) with y|y
  · refine (small_error f (root_nn x) (pow_le_pow_left₀ (root_nn x) y 4) ?_).2
    rw [root_pow,half]
    linarith only [u,high,sq_nonneg (k:ℝ)]
  linarith only [y]

theorem flat {A B C : ℕ} (n0 : 24 ≤ n) (mn : n*m ≤ c) (size : 5*(C+1) ≤ 16*n^2)
    (a0 : a+2*m=c) (b0 : b+m=c)
    (aa : root a ≤ half A+1/10 ∧ half A ≤ root a+1/100)
    (bb : root b ≤ half B+1/10 ∧ half B ≤ root b+1/100)
    (cc : root c ≤ half C+1/10 ∧ half C ≤ root c+1/100) : 2*B ≤ A+C := by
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
  have g0 : 5*((C:ℝ)+1) ≤ 16*(n:ℝ)^2 := by exact_mod_cast size
  unfold half at aa bb cc
  have g : 31 ≤ 9*root c*r^2 := by
    linarith only [f,h,aa.1,bb.2,cc.1]
  have y := pow_le_pow_left₀ (show 0 ≤ (n:ℝ)*r by positivity) cap 2
  have u := mul_le_mul_of_nonneg_right g (sq_nonneg (n:ℝ))
  have v := mul_le_mul_of_nonneg_left y (root_nn c)
  linarith only [u,v,cc.1,g0,sq_nonneg (n:ℝ)]

end A366724.Bend
#print axioms A366724.Bend.flat
#print axioms A366724.Bend.either_side
