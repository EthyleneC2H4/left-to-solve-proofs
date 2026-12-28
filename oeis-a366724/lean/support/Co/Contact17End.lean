import Contact17Rigidity

namespace A366724.Jet
variable {a b d i j : ℤ} {u z : ℝ}

theorem zero_b (h : Narrow u z) (ha : |a| ≤ 9) (hb : |b| ≤ 9) (hd : |d| ≤ 18)
    (f : 10^40*|(j:ℝ)+z*shift*d-z^2*B a b u| ≤ z^2) :
    j=0 := by
  have l := h.zp
  have p : 0 < u := by linarith only [h.up]
  have z1 : z ≤ 1 := by linarith only [h.top]
  have z2 : z*z ≤ z := by nlinarith only [l,z1]
  have t : u*z^2 ≤ u*z := by linarith only [mul_le_mul_of_nonneg_left z2 p.le]
  obtain ⟨_,q,g⟩ := sizes h ha hb hd
  rw [abs_le] at q g
  have y1 := mul_le_mul_of_nonneg_left q.1 l.le
  have y2 := mul_le_mul_of_nonneg_left q.2 l.le
  rw [mul_comm,← le_div_iff₀ (by norm_num : (0:ℝ) < 10^40),abs_le] at f
  unfold B b3 b1 at f
  have us : 0 < u^3*z^2 := by positivity
  have u1 : 0 < u*z^2 := by positivity
  apply vanish
  rw [abs_lt]
  constructor <;> linarith only [f,g,z2,z1,h.high,t,h.low,us,u1,y1,y2]

theorem zero_a (h : Narrow u z) (ha : |a| ≤ 9) (hb : |b| ≤ 9) (hd : |d| ≤ 18)
    (f : 10^40*|(i:ℝ)-z*A a b u| ≤ z)
    (g : 10^40*|(shift:ℝ)*d-z*B a b u| ≤ z) :
    i=0 ∧ d=0 := by
  obtain ⟨x,y,_⟩ := sizes h ha hb hd
  have p : 0 < u := by linarith only [h.up]
  have z0 := h.zp
  have up : 0 < u*z := by positivity
  rw [abs_le] at x y
  rw [mul_comm,← le_div_iff₀ (by norm_num : (0:ℝ) < 10^40),abs_le] at f g
  unfold A a3 a1 at f
  unfold B b3 b1 at g
  apply diophantine hd
  unfold a3 b3
  rw [abs_lt]
  constructor <;> linarith only [f,g,h.top,h.low,up,x,y]

theorem impossible (h : Narrow u z) (ha : |a| ≤ 9) (hb : |b| ≤ 9) (hd : |d| ≤ 18)
    (f : 10^40*|(i:ℝ)-z*A a b u| ≤ z)
    (g : 10^40*|(j:ℝ)+z*shift*d-z^2*B a b u| ≤ z^2) : False := by
  have j0 := zero_b h ha hb hd g
  rw [j0,Int.cast_zero,zero_add,show z*(shift:ℝ)*d-z^2*B a b u=
      z*((shift:ℝ)*d-z*B a b u) by ring,abs_mul,abs_of_pos h.zp,mul_left_comm,sq z] at g
  have g1 := le_of_mul_le_mul_left g h.zp
  obtain ⟨i0,d0⟩ := zero_a h ha hb hd f g1
  rw [i0,Int.cast_zero,zero_sub,abs_neg,abs_mul,abs_of_pos h.zp,mul_left_comm] at f
  rw [d0,Int.cast_zero,mul_zero,zero_sub,abs_neg,abs_mul,abs_of_pos h.zp,mul_left_comm] at g1
  apply barrier ha hb h.up
  · exact le_of_mul_le_mul_left (by simpa using f : z*(10^40*|A a b u|) ≤ z*1) h.zp
  exact le_of_mul_le_mul_left (by simpa using g1 : z*(10^40*|B a b u|) ≤ z*1) h.zp

end A366724.Jet
#print axioms A366724.Jet.zero_b
#print axioms A366724.Jet.zero_a
#print axioms A366724.Jet.impossible
