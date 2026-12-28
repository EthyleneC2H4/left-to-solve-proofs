import FourthModel
namespace A366724.Fourth
variable {x y R f t d a : ℝ}

noncomputable def recenter (d x : ℝ) := p x+d*q x

theorem fit (xp : 0 < x) (cap : 8192*x ≤ 1)
    (yn : 0 ≤ y) (hi : y ≤ 3*x) (dp : 0 ≤ d) (da : d ≤ 4*x^6)
    (tp : 0 ≤ t) (h : t^2=pure y^2+2*d) (edge : |a-t| ≤ 216*x^9) :
    |a-recenter d y| ≤ 512*x^9 := by
  have w : y ≤ 1 := by linarith
  have v : x ≤ 1 := by linarith
  have k := tilt (lower_pure yn) tp dp h (inv yn w)
  have g : |pure y-p y| ≤ y^10 := by
    rw [← polynomial]
    exact Powers.estimate Powers.quarter_ok 10 (by decide) yn
  have z := mul_le_mul da (pow_le_pow_left₀ yn hi 3) (pow_nonneg yn 3) (by positivity)
  have p1 := pow_le_pow_left₀ dp da 2
  have p2 := pow_le_pow_left₀ yn hi 10
  have p3 := pow_le_pow_of_le_one xp.le v (show 9 ≤ 12 by decide)
  have p4 := mul_le_mul_of_nonneg_right cap (pow_nonneg xp.le 9)
  rw [abs_le] at k edge g
  unfold recenter
  rw [abs_le]
  constructor <;> linarith only [k.1,k.2,edge.1,edge.2,g.1,g.2,z,p1,p2,p3,p4,pow_nonneg xp.le 9]

theorem rescale (xp : 0 < x) (cap : 8192*x ≤ 1) (yn : 0 ≤ y) (hi : y ≤ 3*x)
    (rp : 0 < R) (step : 1 ≤ R*x^3) (tp : 0 ≤ t)
    (h : t^2=(R*pure y)^2+29/4) (edge : R^2 * |a-t| ≤ 216) :
    |a/R-recenter (29/(8*R^2)) y| ≤ 512*x^9 := by
  have d : 29/(8*R^2) ≤ 4*x^6 := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [pow_le_pow_left₀ zero_le_one step 2]
  have eq : (t/R)^2=pure y^2+2*(29/(8*R^2)) := by
    rw [div_pow,h]
    field_simp
    ring
  have e : |a/R-t/R| ≤ 216*x^9 := by
    rw [← sub_div,abs_div,abs_of_pos rp,div_le_iff₀ rp]
    apply le_of_mul_le_mul_left _ (sq_pos_of_pos rp)
    linarith only [pow_le_pow_left₀ zero_le_one step 3,edge]
  exact fit xp cap yn hi (by positivity) d (by positivity) eq e

end A366724.Fourth
#print axioms A366724.Fourth.rescale
