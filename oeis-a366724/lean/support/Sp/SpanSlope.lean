import SpanFit
namespace A366724.Beam
variable {t x y : ℝ}

theorem monotone (h : 3 ≤ t) (a : 4*t ≤ x) (b : 4*t ≤ y) (s : x ≤ y) :
    3*(y-x)*x^2*y^2 ≤ norm t x*y^2-norm t y*x^2 := by
  have u : 0 ≤ x := by linarith
  have v : 0 ≤ y := by linarith
  have w : 0 ≤ x*y-(12*t^2+4) := by
    have p := mul_le_mul a b (by linarith) u
    nlinarith only [p,h]
  have z : 0 ≤ (y-x)*(x*y*(x*y-(12*t^2+4))+(t^4+6*t^2+1)*(x+y)) :=
    mul_nonneg (sub_nonneg.mpr s) (add_nonneg (mul_nonneg (by positivity) w) (by positivity))
  unfold norm
  linear_combination z

theorem below (h : 3 ≤ t) :
    3*(4*t^2/3)^2 < 2*norm t (4*t^2/3) := by
  obtain ⟨w,u,v⟩ := exists_nonneg_add_of_le h
  rw [← v,norm,← sub_pos]
  ring_nf
  positivity

theorem above (h : 3 ≤ t) :
    2*norm t (3*t^2/2) < -3*(3*t^2/2)^2 := by
  obtain ⟨w,u,v⟩ := exists_nonneg_add_of_le h
  rw [← v,norm,← sub_pos]
  ring_nf
  positivity

theorem size (h : 3 ≤ t) (a : 4*t ≤ x) (z : 2* |norm t x| ≤ 3*x^2) :
    4*t^2 ≤ 3*x ∧ 2*x ≤ 3*t^2 := by
  have y0 : 0 < x := by linarith
  have p : 0 < x^2 := by positivity
  have n : 4*t ≤ 4*t^2/3 := by nlinarith
  constructor
  · by_contra! y
    have u : x ≤ 4*t^2/3 := by linarith
    have s := monotone h a n u
    have v := mul_lt_mul_of_pos_right (below h) p
    have w := mul_le_mul_of_nonneg_right z (sq_nonneg (4*t^2/3))
    have k := mul_le_mul_of_nonneg_right (le_abs_self (norm t x)) (sq_nonneg (4*t^2/3))
    linarith only [s,v,w,k,mul_nonneg (mul_nonneg (sub_nonneg.mpr u) p.le) (sq_nonneg (4*t^2/3))]
  by_contra! y
  have u : 3*t^2/2 ≤ x := by linarith
  have s := monotone h (by nlinarith : 4*t ≤ 3*t^2/2) a u
  have v := mul_lt_mul_of_pos_right (above h) p
  have w := mul_le_mul_of_nonneg_right z (sq_nonneg (3*t^2/2))
  have k := mul_le_mul_of_nonneg_right (neg_le_abs (norm t x)) (sq_nonneg (3*t^2/2))
  linarith only [s,v,w,k,mul_nonneg (mul_nonneg (sub_nonneg.mpr u) p.le) (sq_nonneg (3*t^2/2))]

end A366724.Beam
#print axioms A366724.Beam.size
