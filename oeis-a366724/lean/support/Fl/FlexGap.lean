import FlexCheck
namespace A366724.Flex
open Nine

structure Spot (q : Part) (k d : ℤ) : Prop where
  ok : Valid q
  big : 22000 ≤ k
  low : q.lo*k ≤ 100*d
  high : 100*d ≤ q.hi*k

variable {k d u v n g z e : ℤ} {q : Part}

theorem range_period (p : Spot q k d) : 66*k ≤ 100*d ∧ 100*d ≤ 75*k := by
  have t : 0 ≤ k := by have := p.big;omega
  exact ⟨(mul_le_mul_of_nonneg_right p.ok.1 t).trans p.low,
    p.high.trans (mul_le_mul_of_nonneg_right p.ok.2.2.1 t)⟩

theorem apart (p : Spot q k d) (h : Check q u v n g) :
    g*k^2 < 484000000*(4*d*k*u-6*k^2*v-24*n*d^2) := by
  obtain ⟨a,b,c⟩ := h
  have kp := p.big
  have ld := p.low
  have hd := p.high
  have gap := p.ok.2.1
  let x := q.hi*k-100*d
  let y := 100*d-q.lo*k
  have sx : 0 ≤ x := by unfold x;omega
  have sy : 0 ≤ y := by unfold y;omega
  have R : g*(x+y)^2 <
      x^2*(48400*quad u v n q.lo q.lo)+2*x*y*(48400*quad u v n q.lo q.hi)+
      y^2*(48400*quad u v n q.hi q.hi) := by
    have t := mul_le_mul_of_nonneg_left b.le (show 0 ≤ 2*x*y by positivity)
    rcases sx.eq_or_lt with w|w
    · have t0 := mul_lt_mul_of_pos_right gap (by omega : 0 < k)
      have yp : 0 < y := by unfold x at w;unfold y;omega
      linarith only [t,mul_le_mul_of_nonneg_left a.le (sq_nonneg x),
        mul_lt_mul_of_pos_left c (show 0 < y^2 by positivity)]
    linarith only [t,mul_lt_mul_of_pos_left a (show 0 < x^2 by positivity),
      mul_le_mul_of_nonneg_left c.le (sq_nonneg y)]
  apply lt_of_mul_lt_mul_left _ (sq_nonneg (q.hi-q.lo))
  unfold quad x y at R
  linarith only [R]

theorem separated (p : Spot q k d) (a : Check q u v n g) (g0 : 0 ≤ g)
    (err : 22000*e ≤ g*k) : e < 4*d*k*u-6*k^2*v-24*n*d^2 := by
  have kp := p.big
  have b := mul_le_mul_of_nonneg_left kp (show 0 ≤ g*k by positivity)
  linarith only [b,err,apart p a]

theorem contradiction (p : Spot q k d) {f : ℤ}
    (a : Check q u v n g) (g0 : 0 ≤ g) (err : 22000*e ≤ g*k)
    (b : Check q (-u) (-v) (-n-1) f) (f0 : 0 ≤ f) (err2 : 22000*(-e) ≤ f*k)
    (eq : 24*d^2*z= -4*d*k*u+6*k^2*v+e) : False := by
  rcases le_or_gt (-n) z with t|t
  · have w := mul_le_mul_of_nonneg_left t (sq_nonneg d)
    linarith only [separated p a g0 err,eq,w]
  have w := mul_le_mul_of_nonneg_left (show z ≤ -n-1 by omega) (sq_nonneg d)
  linarith only [separated p b f0 err2,eq,w]

end A366724.Flex
#print axioms A366724.Flex.contradiction
