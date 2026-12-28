import FifthForm
namespace A366724.Fifth
open A366724.Fourth
variable {x y t a d R : ℝ}

noncomputable def err (d x : ℝ) := 300*d*x^3+531441*x^12

theorem normalize (xp : 0 < x) (cap : 10^10*x ≤ 1)
    (yn : 0 ≤ y) (hi : y ≤ 3*x) (dp : 0 ≤ d) (da : d ≤ 4*x^6)
    (tp : 0 ≤ t) (h : t^2=pure y^2+2*d) (edge : |a-t| ≤ 216*d*x^3) :
    |a-weighted d y| ≤ err d x := by
  have w : y ≤ 1 := by linarith
  have k := tilt (lower_pure yn) tp dp h (Fourth.inv yn w)
  have g : |pure y-extP y| ≤ y^12 := by
    rw [← definition]
    exact Powers.estimate Powers.quarter_ok 12 (by decide) yn
  have z := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ yn hi 3) dp
  have p1 := mul_le_mul_of_nonneg_left da dp
  have p2 := pow_le_pow_left₀ yn hi 12
  have p3 := mul_le_mul_of_nonneg_left
    (pow_le_pow_of_le_one xp.le (by linarith : x ≤ 1) (show 3 ≤ 6 by decide)) dp
  rw [abs_le] at k edge g
  unfold weighted err
  rw [abs_le]
  constructor <;> linarith only [k.1,k.2,edge.1,edge.2,g.1,g.2,z,p1,p2,p3,
    mul_nonneg dp (pow_nonneg xp.le 3)]

theorem fine (xp : 0 < x) (cap : 10^10*x ≤ 1) (yn : 0 ≤ y) (hi : y ≤ 3*x)
    (rp : 0 < R) (step : 1 ≤ R*x^3) (tp : 0 ≤ t)
    (h : t^2=(R*pure y)^2+29/4) (edge : R^2 * |a-t| ≤ 216) :
    |a/R-weighted (29/(8*R^2)) y| ≤ err (29/(8*R^2)) x := by
  have d : 29/(8*R^2) ≤ 4*x^6 := by
    rw [div_le_iff₀ (by positivity)]
    linarith only [pow_le_pow_left₀ zero_le_one step 2]
  have eq : (t/R)^2=pure y^2+2*(29/(8*R^2)) := by
    rw [div_pow,h]
    field_simp
    ring
  have e : |a/R-t/R| ≤ 216*(29/(8*R^2))*x^3 := by
    rw [← sub_div,abs_div,abs_of_pos rp,div_le_iff₀ rp]
    apply le_of_mul_le_mul_left _ (sq_pos_of_pos rp)
    refine edge.trans ?_
    field_simp
    linarith only [step]
  exact normalize xp cap yn hi (by positivity) d (by positivity) eq e

theorem small (xp : 0 < x) (cap : 10^10*x ≤ 1) (dp : 0 ≤ d) :
    200000*err d x ≤ d*x^2/100 + x^10/100000 := by
  have u := mul_le_mul_of_nonneg_right cap (mul_nonneg dp (sq_nonneg x))
  have k := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by positivity) cap 2) (pow_nonneg xp.le 10)
  unfold err
  linarith only [u,k,mul_nonneg dp (pow_nonneg xp.le 3),pow_nonneg xp.le 12]

end A366724.Fifth
#print axioms A366724.Fifth.fine
#print axioms A366724.Fifth.small

