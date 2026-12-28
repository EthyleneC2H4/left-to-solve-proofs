import ValeLines
namespace A366724.Vale.Beam

def leading (a d : ℤ) := a^3-111*a*d^2-1600*d^3
def der (u w t : ℤ) := u^2+u*w+w^2-111*t^2
def close (a d x m : ℤ) := 0 < d*x-a*m ∧ m*(d*x-a*m) < 9*d

variable {a d x m u w t : ℤ}

theorem strong (b : 0 < t) (p : 14*t ≤ u) (q : 14*t ≤ w) : 477*t^2 ≤ der u w t := by
  obtain ⟨i,s,f⟩ := exists_nonneg_add_of_le p
  obtain ⟨j,r,g⟩ := exists_nonneg_add_of_le q
  unfold der
  rw [← f,← g]
  apply sub_nonneg.mp
  ring_nf
  positivity

theorem between (h : plane x m=0) (s : 100 ≤ m) (u : 7*m ≤ x) :
    14*m < x ∧ x < 15*m := by
  have p : 0 < m := by omega
  have a : 0 < x-14*m := by
    have k : 0 < x^2+14*m*x+85*m^2 := by
      have : 0 < x := by omega
      positivity
    apply pos_of_mul_pos_left _ k.le
    rw [show (x-14*m)*(x^2+14*m*x+85*m^2)=410*m^3+261*x-5184 by
      unfold plane at h;linear_combination h]
    linarith only [u,s,pow_pos p 3]
  have b : 0 < 15*m-x := by
    have k : 0 < x^2+15*m*x+114*m^2-261 := by nlinarith
    apply pos_of_mul_pos_left _ k.le
    rw [show (15*m-x)*(x^2+15*m*x+114*m^2-261)=110*m^3-3915*m+5184 by
      unfold plane at h;linear_combination -h]
    linarith only [s,mul_le_mul_of_nonneg_left (show 10000 ≤ m^2 by nlinarith) p.le]
  omega

theorem close_point (h : plane x m=0) (s : 100 ≤ m) (y0 : 7*m ≤ x) (md : 10*m^2 ≤ d)
    (r : 14*d ≤ a) (k : -600*d^2 ≤ leading a d) (l : leading a d < 0) : close a d x m := by
  obtain ⟨y,z⟩ := between h s y0
  have mp : 0 < m := by omega
  have dp : 0 < d := by nlinarith
  have e : (d*x-a*m)*der (d*x) (a*m) (d*m)=d^3*(261*x-5184)-leading a d*m^3 := by
    unfold plane at h
    unfold leading der
    linear_combination d^3*h
  have u : 14*(d*m) ≤ d*x := by linarith only [mul_le_mul_of_nonneg_left y.le dp.le]
  have v : 14*(d*m) ≤ a*m := by rw [← mul_assoc];gcongr
  have b := strong (mul_pos dp mp) u v
  have c : 0 < d*x-a*m := by
    apply pos_of_mul_pos_left _ ((show 0 ≤ 477*(d*m)^2 by positivity).trans b)
    rw [e]
    exact sub_pos.mpr ((mul_neg_of_neg_of_pos l (by positivity : 0 < m^3)).trans
      (mul_pos (by positivity) (by omega)))
  refine ⟨c,?_⟩
  apply lt_of_mul_lt_mul_right _ (by positivity : 0 ≤ 477*d^2*m)
  have b1 := mul_le_mul_of_nonneg_left b c.le
  have b2 := mul_le_mul_of_nonneg_right k (by positivity : 0 ≤ m^3)
  have b3 := mul_le_mul_of_nonneg_left md (by positivity : 0 ≤ d^2*m)
  have b4 := mul_lt_mul_of_pos_left z (by positivity : 0 < d^3)
  linarith only [b1,b2,b3,b4,e,show 0 < d^3*m by positivity,show 0 < d^3 by positivity]

theorem trapped {p q r : ℤ} (c : close a d x m) (dp : 0 < d) (mp : 0 < m)
    (qp : 0 < q) (g : q ≤ m) (y : m < r) (l : |a*q-d*p| * r ≤ d) :
    0 ≤ x*q-m*p ∧ x*q-m*p ≤ 9 := by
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
  have z : x*q-m*p < 10 := by
    apply lt_of_mul_lt_mul_left _ dp.le
    linarith only [h.2,v,c.2]
  omega

end A366724.Vale.Beam
#print axioms A366724.Vale.Beam.close_point
#print axioms A366724.Vale.Beam.trapped
