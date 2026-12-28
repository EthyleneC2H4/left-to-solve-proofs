import SpanZone
namespace A366724.Beam

variable {t s d y : ℝ}

theorem derivative (h : 3 ≤ t) (a : 4*t ≤ s) (b : 4*t ≤ y) :
    3* |s-y| *s^2*y^2 ≤ |norm t s| *y^2+|norm t y| *s^2 := by
  have r := mul_le_mul_of_nonneg_right (le_abs_self (norm t s)) (sq_nonneg y)
  have u := mul_le_mul_of_nonneg_right (le_abs_self (norm t y)) (sq_nonneg s)
  have v := mul_le_mul_of_nonneg_right (neg_le_abs (norm t s)) (sq_nonneg y)
  have w := mul_le_mul_of_nonneg_right (neg_le_abs (norm t y)) (sq_nonneg s)
  rcases le_total s y with q|q
  · rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr q)]
    linarith only [r,w,monotone h a b q]
  rw [abs_of_nonneg (sub_nonneg.mpr q)]
  linarith only [u,v,monotone h b a q]

theorem Zone.delta (e : Zone t s d) (f : Fits t y) :
    300000000*d*(d*s)* |d*s-d*y| ≤ 100000000*(45000+116*d)+d^2*(d*s) := by
  obtain ⟨dp,sh,b⟩ := e.pos
  have h := e.tp
  have c : 4*t ≤ y := by nlinarith only [f.low,h]
  have yp : 0 < y := by linarith only [h,c]
  have sp : 0 < s := by linarith only [sh]
  rw [← mul_sub,abs_mul,abs_of_pos dp]
  have u := mul_le_mul_of_nonneg_left (derivative h b c) (by positivity : 0 ≤ 100000000*d^3)
  have v := mul_le_mul_of_nonneg_right e.sharp (sq_nonneg y)
  have w := mul_le_mul_of_nonneg_right f.close (by positivity : 0 ≤ d^3*s^2)
  apply le_of_mul_le_mul_left _ (by positivity : 0 < s*y^2)
  linarith only [u,v,w]

theorem Zone.restrict (e : Zone t s d) (f : Fits t y) {l : ℝ} (a : 0 < l) (b : l ≤ d*s) :
    300000000*d*l* |d*s-d*y| ≤ 100000000*(45000+116*d)+d^2*l := by
  have dp := e.pos.1
  have u := mul_le_mul_of_nonneg_left (e.delta f) a.le
  apply le_of_mul_le_mul_left _ (lt_of_lt_of_le a b)
  have t1 := mul_le_mul_of_nonneg_right b (show 0 ≤ 45000+116*d by positivity)
  linarith only [u,t1]

end A366724.Beam
#print axioms A366724.Beam.Zone.restrict
