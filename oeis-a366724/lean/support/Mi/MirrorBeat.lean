import MirrorTest
namespace A366724.Mirror
open A366724.Fiber

noncomputable def alpha : ℝ := Real.sqrt (Real.sqrt 2)
noncomputable def beta : ℝ := 1+alpha+alpha^2+alpha^3

theorem alpha_four : alpha^4=2 := by
  unfold alpha
  rw [show (4:ℕ)=2*2 by rfl,pow_mul,Real.sq_sqrt (by positivity),Real.sq_sqrt (by norm_num)]

theorem alpha_range : 0 ≤ alpha ∧ alpha ≤ 2 := by
  have w : 0 ≤ alpha := Real.sqrt_nonneg _
  refine ⟨w,?_⟩
  by_contra! a
  have v := pow_lt_pow_left₀ a (by norm_num : (0:ℝ) ≤ 2) (by decide : 4 ≠ 0)
  linarith only [alpha_four,v]

theorem reciprocal : (alpha-1)*beta=1 := by
  unfold beta
  linear_combination alpha_four

theorem beta_range : 0 ≤ beta ∧ beta ≤ 15 := by
  obtain ⟨a,b⟩ := alpha_range
  unfold beta
  constructor
  · positivity
  linarith only [b,pow_le_pow_left₀ a b 2,pow_le_pow_left₀ a b 3]

theorem squeeze {x y : ℝ} (bx : 10^6 ≤ x) (k : x ≤ y) (hi : 5*y < 6*x)
    (e : y^4 - 2*x^4 + 58*(2*x^2-y^2)+768*(y-2*x)+2247=0) :
    0 ≤ alpha*x-y ∧ 100*(alpha*x-y)<1 := by
  have xp : 0 < x := by linarith
  have yp : 0 < y := xp.trans_le k
  have p := alpha_range.1
  have pos : 2*x^4-y^4 > 0 := by
    have g := mul_nonneg (show 0 ≤ 6*x-5*y by linarith) (show 0 ≤ 6*x+5*y by positivity)
    linarith only [e,g,k,bx,sq_nonneg (x-21)]
  have f : (alpha*x)^4=2*x^4 := by rw [mul_pow,alpha_four]
  constructor
  · by_contra! q
    have a := pow_le_pow_left₀ (mul_nonneg p xp.le) (show alpha*x≤y by linarith) 4
    linarith only [a,pos,f]
  by_contra! wide
  have t := pow_le_pow_left₀ (show 0 ≤ y+1/100 by positivity)
    (show y+1/100 ≤ alpha*x by linarith) 4
  have u := mul_nonneg (show 0 ≤ y-10^6 by linarith) (sq_nonneg y)
  have v := pow_le_pow_left₀ xp.le k 2
  linarith only [f,t,u,v,e,bx,hi,yp,sq_nonneg y]

theorem floor_branch {b c : ℕ} (a : Cone b c) (h : hits b c) :
    let x := 2*(b:ℝ)+1
    let y := 2*(c:ℝ)+1
    0 ≤ alpha*x-y ∧ 100*(alpha*x-y)<1 := by
  have j := a.bh
  have k := a.cl
  have l := a.cr
  dsimp only [M,lft,rgt,denom] at j k l
  norm_num at j k l
  have e : (2*(c:ℤ)+1)^4-2*(2*(b:ℤ)+1)^4+
      58*(2*(2*(b:ℤ)+1)^2-(2*(c:ℤ)+1)^2)+768*((2*(c:ℤ)+1)-2*(2*(b:ℤ)+1))+2247=0 := by
    have z := (exact_hit a).mp h
    unfold Fiber.poly at z
    linear_combination 16*z
  apply squeeze
  · exact_mod_cast (by norm_num; omega : (10:ℕ)^6 ≤ 2*b+1)
  · exact_mod_cast (by omega : 2*b+1 ≤ 2*c+1)
  · exact_mod_cast (by omega : 5*(2*c+1)<6*(2*b+1))
  exact_mod_cast e

end A366724.Mirror
#print axioms A366724.Mirror.floor_branch
