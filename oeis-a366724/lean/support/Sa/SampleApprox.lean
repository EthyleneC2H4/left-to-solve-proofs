import SampleCost
namespace A366724.Sample
open A366724.Fourth
variable {x y R f t d a : ℝ}
theorem coarse (xp : 0 < x) (cap : 8192*x ≤ 1) (yn : 0 ≤ y) (hi : y ≤ 3*x)
    (rp : 0 < R) (step : 1 ≤ R*x^3) (tp : 0 ≤ t)
    (h : t^2=(R*pure y)^2+29/4) (edge : R^2 * |a-t| ≤ 216*(R*x^3)) :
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
    linarith only [le_self_pow₀ step (by decide : 3 ≠ 0),edge]
  exact Fourth.fit xp cap yn hi (by positivity) d (by positivity) eq e

theorem precise (xp : 0 < x) (cap : 10^10*x ≤ 1) (yn : 0 ≤ y) (hi : y ≤ 3*x)
    (rp : 0 < R) (step : 1 ≤ R*x^3) (tp : 0 ≤ t)
    (h : t^2=(R*pure y)^2+29/4) (edge : R^2 * |a-t| ≤ 216*(R*x^3)) :
    |a/R-Fifth.weighted (29/(8*R^2)) y| ≤ Fifth.err (29/(8*R^2)) x := by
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
  exact Fifth.normalize xp cap yn hi (by positivity) d (by positivity) eq e


end A366724.Sample
#print axioms A366724.Sample.coarse
#print axioms A366724.Sample.precise
