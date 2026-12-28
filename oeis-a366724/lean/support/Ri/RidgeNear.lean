import MeasureProject
import RidgeLines
namespace A366724.Bay.Ridge

def leading (a d : ℤ) := a^3-47*a*d^2-144*d^3
def der (u w t : ℤ) := u^2+u*w+w^2-47*t^2
def close (a d x m : ℤ) := 0 < d*x-a*m ∧ m*(d*x-a*m) < 2*d

variable {a d x m u w t : ℤ}

theorem strong (b : 0 < t) (p : 8*t ≤ u) (q : 8*t ≤ w) : 145*t^2 ≤ der u w t := by
  obtain ⟨i,s,f⟩ := exists_nonneg_add_of_le p
  obtain ⟨j,r,g⟩ := exists_nonneg_add_of_le q
  unfold der
  rw [← f,← g]
  apply sub_nonneg.mp
  ring_nf
  positivity

theorem close_point (h : plane x m=0) (s : 6 ≤ m) (md : 10*m^2 ≤ d)
    (r : 8*d ≤ a) (k : -200*d^2 ≤ leading a d) (l : leading a d < 0) : close a d x m := by
  obtain ⟨y,z⟩ := MW.between h s
  have mp : 0 < m := by omega
  have dp : 0 < d := by nlinarith
  have e : (d*x-a*m)*der (d*x) (a*m) (d*m)=d^3*(29*x-192)-leading a d*m^3 := by
    unfold plane at h
    unfold leading der
    linear_combination d^3*h
  have u : 8*(d*m) ≤ d*x := by linarith only [mul_le_mul_of_nonneg_left y.le dp.le]
  have v : 8*(d*m) ≤ a*m := by rw [← mul_assoc];gcongr
  have b := strong (mul_pos dp mp) u v
  have c : 0 < d*x-a*m := by
    apply pos_of_mul_pos_left _ ((show 0 ≤ 145*(d*m)^2 by positivity).trans b)
    rw [e]
    exact sub_pos.mpr ((mul_neg_of_neg_of_pos l (by positivity : 0 < m^3)).trans
      (mul_pos (by positivity) (by omega)))
  refine ⟨c,?_⟩
  apply lt_of_mul_lt_mul_right _ (by positivity : 0 ≤ 145*d^2*m)
  have b1 := mul_le_mul_of_nonneg_left b c.le
  have b2 := mul_le_mul_of_nonneg_right k (by positivity : 0 ≤ m^3)
  have b3 := mul_le_mul_of_nonneg_left md (by positivity : 0 ≤ d^2*m)
  have b4 := mul_lt_mul_of_pos_left z (by positivity : 0 < d^3)
  linarith only [b1,b2,b3,b4,e,show 0 < d^3*m by positivity,show 0 < d^3 by positivity]

theorem trapped {p q r : ℤ} (c : close a d x m) (dp : 0 < d) (mp : 0 < m)
    (qp : 0 < q) (g : q ≤ m) (y : m < r) (l : |a*q-d*p| * r ≤ d) :
    0 ≤ x*q-m*p ∧ x*q-m*p ≤ 2 := by
  have h : |a*q-d*p| * m < d := by
    rcases (abs_nonneg (a*q-d*p)).eq_or_lt with z|z
    · rwa [← z,zero_mul]
    exact (mul_lt_mul_of_pos_left y z).trans_le l
  rw [← abs_of_pos mp] at h
  rw [← abs_mul,abs_lt] at h
  have u := mul_pos c.1 qp
  have v := mul_le_mul_of_nonneg_right g c.1.le
  have s : -1 < x*q-m*p := by
    apply lt_of_mul_lt_mul_left _ dp.le
    linarith only [h.1,u]
  have z : x*q-m*p < 3 := by
    apply lt_of_mul_lt_mul_left _ dp.le
    linarith only [h.2,v,c.2]
  omega

end A366724.Bay.Ridge
#print axioms A366724.Bay.Ridge.close_point
#print axioms A366724.Bay.Ridge.trapped
