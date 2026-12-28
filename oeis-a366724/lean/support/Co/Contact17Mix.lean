import Contact17Bound
namespace A366724.Jet
open Series
variable {i j k : Fin 4} {y z x s a b c t : ℝ}

theorem two_small (h : Fine y z) (l : y*|a| ≤ 10^7) (r : y*|b| ≤ 10^7)
    (m : |c| ≤ 4*y) : 10^100*|a*b*c| ≤ z^2 := by
  rw [abs_mul,abs_mul]
  have u := h.yp
  have t := mul_le_mul l r (by positivity) (by norm_num)
  have p := mul_le_mul_of_nonneg_left m (show 0 ≤ |a| * |b| by positivity)
  apply le_of_mul_le_mul_left _ u
  linarith only [mul_le_mul_of_nonneg_left p u.le,t,h.inverse]

theorem one_small (l : 10^100*|a| ≤ z^2) (r : |b| ≤ 2) (m : |c| ≤ 2) :
    10^100*|a*b*c| ≤ 4*z^2 := by
  rw [abs_mul,abs_mul]
  have p := mul_le_mul r m (abs_nonneg _) (by norm_num)
  linarith only [l,mul_le_mul_of_nonneg_left p (abs_nonneg a)]

theorem add6 {m n x u v w : ℝ}
    (a : 10^100*|m| ≤ 4*z^2) (b : 10^100*|n| ≤ 4*z^2)
    (c : 10^100*|x| ≤ 4*z^2) (d : 10^100*|u| ≤ z^2)
    (e : 10^100*|v| ≤ z^2) (f : 10^100*|w| ≤ z^2) :
    10^95*|m+n+x+u+v+w| ≤ z^2 := by
  rw [mul_comm,← le_div_iff₀ (by norm_num : (0:ℝ) < 10^100),abs_le] at a b c d e f
  rw [mul_comm,← le_div_iff₀ (by norm_num : (0:ℝ) < 10^95),abs_le]
  constructor <;> linarith only [a,b,c,d,e,f,sq_nonneg z]

namespace Point
variable (p : Point i y z x s)
include p

theorem abs_F : |F i z| ≤ 2 := by
  have l := (shape p.fine i).main
  rw [abs_le]
  exact ⟨by linarith only [l],l.2⟩

theorem raw_abs : |x| ≤ 4*y := by rw [abs_of_nonneg p.xp];exact p.cap

theorem approx_abs : |y*F i z| ≤ 4*y := by
  rw [abs_of_nonneg p.central.1]
  linarith only [p.central,p.y1]

theorem one : 10^95*|x-y*F i z| ≤ z^2 := by
  apply le_of_mul_le_mul_left _ p.fine.yp
  linarith only [p.fine.inverse,p.rough,abs_nonneg (x-y*F i z),
    mul_nonneg p.fine.yp.le (abs_nonneg (x-y*F i z))]

end Point
end A366724.Jet
#print axioms A366724.Jet.Point.one
#print axioms A366724.Jet.two_small
