import BendBase
import BendPoly
namespace A366724.Bend
variable {x v m K k i n t d : ℕ} {r b R S : ℝ}

noncomputable def root (x : ℕ) : ℝ := Real.sqrt (Real.sqrt (stamp x))
noncomputable def half (k : ℕ) : ℝ := (k:ℝ)+1/2

theorem root_nn (x : ℕ) : 0 ≤ root x := Real.sqrt_nonneg _

theorem root_pow (x : ℕ) : (root x)^4=stamp x := by
  rw [root, show 4=2*2 by rfl,pow_mul,Real.sq_sqrt (Real.sqrt_nonneg _),
    Real.sq_sqrt (by positivity)]

theorem less4 (hs : 0 ≤ S) (h : R^4 ≤ S^4) : R ≤ S := by
  by_contra! bad
  exact (pow_lt_pow_left₀ bad hs (by decide : (4:ℕ) ≠ 0)).not_ge h

theorem small_error (sr : 1500 ≤ S) (rr : 0 ≤ R) (h : R^4 ≤ S^4)
    (hi : S^4 ≤ R^4+15*S^2) : R ≤ S ∧ S ≤ R+1/100 := by
  have p : 0 < S := by linarith only [sr]
  have l := less4 p.le h
  have z := mul_nonneg (sub_nonneg.mpr l)
    (show 0 ≤ S^2*R+S*R^2+R^3 by positivity)
  have u : (S-R)*S ≤ 15 := by
    apply le_of_mul_le_mul_right _ (show 0 < S^2 by positivity)
    linarith only [z,hi]
  constructor
  · exact l
  linarith only [u,mul_le_mul_of_nonneg_left sr (sub_nonneg.mpr l)]

theorem around (h : 2048 ≤ K) (sm : 2*(v+2)^2 < K) (hv : 3 ≤ v)
    (hk : 4*K ≤ 5*k) (p : Cross.located v x k) :
    root x ≤ half k ∧ half k ≤ root x+1/100 := by
  have a := side hv p
  have l : (1500:ℝ) ≤ k := by exact_mod_cast (show 1500 ≤ k by omega)
  have big : 8*(v*(v+1)) ≤ 5*k := by linarith only [sm,hk,Nat.zero_le v]
  have d := Nat.mul_le_mul_left k big
  have hi : (stamp x:ℝ) ≤ ((k:ℝ)^2+k-7)^2+(96+12*(v:ℝ)*(v+1))*k := by
    exact_mod_cast (show (stamp x:ℤ) ≤ ((k:ℤ)^2+k-7)^2+(96+12*(v:ℤ)*(v+1))*k by
      have b := a.2
      unfold core err at b
      push_cast at b
      exact b)
  have lo : ((k:ℝ)^2+k-7)^2 ≤ stamp x := by
    have b := a.1
    unfold core at b
    exact_mod_cast b
  have z : (k:ℝ)*(8*(v*(v+1):ℝ)) ≤ k*(5*(k:ℝ)) := by exact_mod_cast d
  apply small_error (by unfold half;linarith only [l]) (root_nn x)
  · rw [root_pow,half]
    linarith only [hi,z,mul_le_mul_of_nonneg_right l (Nat.cast_nonneg k : (0:ℝ) ≤ k),l]
  rw [root_pow,half]
  linarith only [lo,l,sq_nonneg (k:ℝ)]

theorem quarter_scale (x t : ℕ) (r : ℝ) (rp : 0 ≤ r) (cap : 11*r ≤ 3)
    (h : (stamp x:ℝ)=(stamp t:ℝ)*(1-r)) :
    root t*lower r ≤ root x ∧ root x ≤ root t*upper r := by
  have a := quarter rp cap
  constructor
  · apply less4 (root_nn x)
    rw [mul_pow,root_pow,root_pow,h]
    exact mul_le_mul_of_nonneg_left a.2.2.1 (by positivity)
  apply less4 (mul_nonneg (root_nn _) a.2.1)
  rw [mul_pow,root_pow,root_pow,h]
  exact mul_le_mul_of_nonneg_left a.2.2.2 (by positivity)

end A366724.Bend
#print axioms A366724.Bend.around
#print axioms A366724.Bend.quarter_scale
