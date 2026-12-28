import SpanSlope
namespace A366724.Beam

def offset (t d : ℝ) := 58*d^2*(t^2+1)+768*d

structure Zone (t s d : ℝ) : Prop where
  tp : 3 ≤ t
  dp : 1 ≤ d
  ylo : 90000 ≤ d*s
  yhi : d*s ≤ 2000001
  wide : 9*(t-1) ≤ s
  error : |d^4*norm t s+116*d^2*s-offset t d| ≤ 45000*(d*s)

namespace Zone
variable {t s d : ℝ} (e : Zone t s d)
include e

theorem pos : 0 < d ∧ 18 ≤ s ∧ 4*t ≤ s := by
  have u := e.dp
  have v := e.wide
  have w := e.tp
  constructor <;> [linarith; constructor <;> linarith]

theorem budget : offset t d ≤ d*(d*s)^2 := by
  obtain ⟨a,b,_⟩ := e.pos
  have z := e.wide
  have p := e.tp
  have k : 81*t^2 ≤ s^2+18*s+81 := by
    nlinarith only [mul_le_mul (show 9*t ≤ s+9 by linarith only [z])
      (show 9*t ≤ s+9 by linarith only [z]) (by linarith only [p]) (by linarith only [b])]
  have y := e.ylo
  have u : offset t d ≤ (3:ℝ)/4*(d*s)^2+64*d*(d*s) := by
    unfold offset
    linarith only [mul_le_mul_of_nonneg_left k (sq_nonneg d),
      mul_le_mul_of_nonneg_left b (sq_nonneg d),mul_le_mul_of_nonneg_left y a.le,sq_nonneg (d*s),sq_nonneg d]
  have t1 := mul_le_mul_of_nonneg_right e.dp (sq_nonneg (d*s))
  have t2 := mul_le_mul_of_nonneg_right y (show 0 ≤ d*(d*s) by
    exact mul_nonneg a.le (by linarith only [y]))
  linarith only [u,t1,t2,sq_nonneg (d*s)]

theorem rough : 2* |norm t s| ≤ 3*s^2 := by
  obtain ⟨a,b,_⟩ := e.pos
  have h := e.ylo
  have c : 0 < s := by linarith
  have x := mul_le_mul_of_nonneg_right e.dp (show 0 ≤ d*(d*s)^2 by positivity)
  have y := mul_le_mul_of_nonneg_right e.dp (sq_nonneg (d*s))
  have w := mul_le_mul_of_nonneg_right h (show 0 ≤ d*s by positivity)
  have g := mul_le_mul_of_nonneg_right h (show 0 ≤ d*(d*s) by positivity)
  have n : 0 ≤ offset t d := by unfold offset;positivity
  obtain ⟨l,r⟩ := abs_le.mp e.error
  apply le_of_mul_le_mul_left _ (pow_pos a 4)
  rcases le_total 0 (norm t s) with z|z
  · rw [abs_of_nonneg z]
    linarith only [r,x,y,w,e.budget,show 0 < d^2*s by positivity]
  rw [abs_of_nonpos z]
  linarith only [l,x,y,w,g,n,show 0 < d^2*s by positivity]

theorem range : 4*t^2 ≤ 3*s ∧ 2*s ≤ 3*t^2 := size e.tp e.pos.2.2 e.rough

theorem window : 9/2 ≤ t ∧ t < 2048 ∧ 27 ≤ s ∧ d ≤ 74075 := by
  obtain ⟨a,b⟩ := e.range
  have c := e.wide
  have u := e.tp
  have v : 9/2 ≤ t := by nlinarith only [b,c,u]
  have w : 27 ≤ s := by nlinarith only [a,v]
  have x := mul_le_mul_of_nonneg_right e.dp (show 0 ≤ s by linarith only [w])
  have k := e.yhi
  exact ⟨v,by nlinarith only [a,x,k,v],w,by nlinarith only [k,e.dp,w]⟩

theorem sharp : d^3* |norm t s| ≤ (45000+116*d)*s := by
  obtain ⟨a,b,_⟩ := e.pos
  have h := e.range.1
  have t1 : 0 ≤ offset t d := by unfold offset; positivity
  have t2 : offset t d ≤ 116*d^2*s := by
    unfold offset
    linarith only [mul_le_mul_of_nonneg_left h (sq_nonneg d),
      mul_le_mul_of_nonneg_left b (sq_nonneg d),mul_le_mul_of_nonneg_left e.ylo a.le,
      mul_pos (pow_pos a 2) (show 0 < s by linarith only [b])]
  obtain ⟨l,r⟩ := abs_le.mp e.error
  apply le_of_mul_le_mul_left _ a
  rcases le_total 0 (norm t s) with z|z
  · rw [abs_of_nonneg z]
    linarith only [r,t1,t2]
  rw [abs_of_nonpos z]
  linarith only [l,t1]

end Zone
end A366724.Beam
#print axioms A366724.Beam.Zone.sharp
#print axioms A366724.Beam.Zone.window
