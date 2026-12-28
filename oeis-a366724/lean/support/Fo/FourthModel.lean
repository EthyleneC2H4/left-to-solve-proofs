import FourthSign
import WeightShape
namespace A366724.Fourth
variable {x y R f t d a : ℝ}

noncomputable def pure (x : ℝ) := Powers.root Powers.quarter x

theorem lower_pure (h : 0 ≤ y) : 1 ≤ pure y := by
  have u := Powers.positive Powers.quarter h
  have g : 1 ≤ Powers.root Powers.half y := by
    have t := Powers.half_sq h
    have p := Powers.positive Powers.half h
    nlinarith only [t,p,h]
  rw [← Powers.quarter_sq h] at g
  unfold pure
  nlinarith only [u,g]

theorem inv (h : 0 ≤ y) (k : y ≤ 1) : |1-pure y*q y| ≤ 2*y^3 := by
  let v := 1+y/4-3*y^2/32
  have l : |pure y-v| ≤ y^3 := by
    have t := Powers.estimate Powers.quarter_ok 3 (by decide) h
    norm_num [Finset.sum_range_succ,Powers.c,Powers.coeff,Powers.quarter] at t
    unfold v pure
    rw [show 1+y/4-3*y^2/32=1+1/4*y+ -(3/32*y^2) by ring]
    exact t
  have a := mul_le_mul_of_nonneg_left k h
  have u : 0 ≤ q y ∧ q y ≤ 1 := by
    unfold q
    constructor <;> linarith only [a,k,h,sq_nonneg y]
  have g := mul_le_of_le_one_right (abs_nonneg (pure y-v)) u.2
  have j : |(pure y-v)*q y| ≤ y^3 := by
    rw [abs_mul,abs_of_nonneg u.1]
    exact g.trans l
  have z : v*q y=1+y^3/16-15*y^4/1024 := by unfold v q;ring
  rw [abs_le] at j ⊢
  constructor <;> linarith only [j.1,j.2,z,pow_nonneg h 4,pow_nonneg h 3,
    mul_le_mul_of_nonneg_left k (pow_nonneg h 3)]

theorem tilt (fp : 1 ≤ f) (tp : 0 ≤ t) (dp : 0 ≤ d)
    (e : t^2=f^2+2*d) (a : |1-f*R| ≤ 2*y^3) :
    |t-(f+d*R)| ≤ 2*d*y^3+d^2/2 := by
  have u : 0 ≤ t-f := by nlinarith only [e,fp,tp,dp]
  have g : t-f ≤ d := by nlinarith only [e,mul_le_mul_of_nonneg_right fp u,sq_nonneg (t-f)]
  have m := pow_le_pow_left₀ u g 2
  have b := abs_le.mp a
  have l := mul_le_mul_of_nonneg_left b.1 dp
  have v := mul_le_mul_of_nonneg_left b.2 dp
  have w := le_mul_of_one_le_left (abs_nonneg (t-(f+d*R))) fp
  refine w.trans ?_
  rw [← abs_of_pos (lt_of_lt_of_le zero_lt_one fp),← abs_mul,abs_of_pos (lt_of_lt_of_le zero_lt_one fp),abs_le]
  constructor <;> linarith only [l,v,m,sq_nonneg (t-f),e]

end A366724.Fourth
#print axioms A366724.Fourth.inv
#print axioms A366724.Fourth.tilt
