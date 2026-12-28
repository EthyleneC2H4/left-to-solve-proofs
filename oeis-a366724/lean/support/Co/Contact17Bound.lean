import Contact17Error

namespace A366724.Jet
open Series
variable {y z f c d : ℝ}

theorem add4 {x a b c d t : ℝ} (eq : x=a-b-c+d)
    (h : |a| ≤ t) (i : |b| ≤ t) (j : |c| ≤ 232*t) (k : |d| ≤ 8000*t) :
    |x| ≤ 10000*t := by
  rw [abs_le] at h i j k ⊢
  constructor <;> linarith only [h,i,j,k,eq]

theorem weak {a b c : ℝ} (h : 10^120*|a| ≤ b) (q : |c| ≤ f) (fp : 0 ≤ f)
    (yp : 0 < y) : |y*c*a| ≤ f*(y*b/10^120) := by
  rw [abs_mul,abs_mul,abs_of_pos yp]
  have l : y*|c| ≤ y*f := mul_le_mul_of_nonneg_left q yp.le
  have k := mul_le_mul_of_nonneg_right l (abs_nonneg a)
  have t := mul_le_mul_of_nonneg_left h (show 0 ≤ y*f by positivity)
  linarith only [k,t]

namespace Point
variable {i : Fin 4} {x s : ℝ} (p : Point i y z x s)
include p

theorem sharp : 10^100*|defect i y z x s| ≤ z^2 := by
  have yp := p.fine.yp
  obtain ⟨e,u,v⟩ := p.terms
  have f1 := (shape p.fine i).main
  have f0 : 0 ≤ F i z := by linarith only [f1]
  have f2 : |F i z| ≤ 2 := by rw [abs_of_nonneg f0];exact f1.2
  have k : |58*F i z^2| ≤ 232 := by
    rw [abs_mul,abs_pow,abs_of_pos (by norm_num : (0:ℝ)<58)]
    linarith only [pow_le_pow_left₀ (abs_nonneg _) f2 2]
  have j : |4*fee s*F i z| ≤ 8000 := by
    rw [abs_mul,abs_mul,abs_of_pos (by norm_num : (0:ℝ)<4)]
    linarith only [mul_le_mul p.price f2 (abs_nonneg _) (by norm_num)]
  have r : |4*y*F i z^3*defect i y z x s| ≤ 10000*(y*z^2/10^120) := by
    apply add4 (transformed _ _ _ _ _)
    · linarith only [p.cost,p.fine.inverse,show (0:ℝ) ≤ y*z^2 by positivity]
    · rw [abs_mul,abs_of_pos yp]
      linarith only [mul_le_mul_of_nonneg_left e yp.le]
    · rw [mul_comm 58 y,mul_assoc y 58]
      exact weak u k (by norm_num) yp
    · rw [mul_comm 4 y,mul_assoc y 4,mul_assoc y (4*fee s)]
      exact weak v j (by norm_num) yp
  rw [abs_mul,abs_of_nonneg (by positivity : 0 ≤ 4*y*F i z^3)] at r
  have m : 1 ≤ 8*F i z^3 := by
    linarith only [pow_le_pow_left₀ (show (0:ℝ) ≤ 1/2 by norm_num) f1.1 3]
  have b := mul_le_mul_of_nonneg_right m (show 0 ≤ y*|defect i y z x s| by positivity)
  apply le_of_mul_le_mul_left _ yp
  linarith only [b,r,show 0 ≤ y*z^2 by positivity]

end Point
end A366724.Jet
#print axioms A366724.Jet.Point.sharp
