import DyadicBounds
namespace A366724.Dyadic
variable {k R E H a b c d r h l u v w z L T : ℤ}

theorem deviation (s : Scale k R E L) (p : Three k R E H a b c u v w r h) :
    |b^2-2*a^2| ≤ 2*L*k^2 := by
  rw [close p,abs_le]
  have e := mul_le_mul_of_nonneg_right s.lp (sq_nonneg k)
  constructor <;> linarith only [e,p.one.base,p.one.cost,p.two.base,p.two.cost,s.rp,s.cap,s.load,sq_nonneg k]

theorem ratio (s : Scale k R E L) (p : Three k R E H a b c u v w r h)
    (sl : 1000*L ≤ k) : 1413*a < 1000*b ∧ 1000*b < 1415*a := by
  have i := pow_le_pow_left₀ (sq_nonneg k) p.one.lo 2
  have g : 0 < k := by linarith only [s.kp]
  have kp : 0 < k^2 := by positivity
  have y := mul_le_mul_of_nonneg_right sl kp.le
  have x := mul_le_mul_of_nonneg_right s.kp (pow_nonneg g.le 3)
  have d : 1000 * |b^2-2*a^2| ≤ a^2 := by
    linarith only [x,y,i,deviation s p,pow_nonneg g.le 3]
  have ap : 0 < a := by linarith only [p.one.lo,kp]
  have bp : 0 < b := by linarith only [p.two.lo,kp]
  constructor
  · by_contra! q
    have y1 := pow_le_pow_left₀ (by positivity) q 2
    linarith only [d,neg_le_abs (b^2-2*a^2),y1,sq_pos_of_pos ap]
  by_contra! q
  have y1 := pow_le_pow_left₀ (by positivity) q 2
  linarith only [d,le_abs_self (b^2-2*a^2),y1,sq_pos_of_pos ap]

theorem noninteger (ap : 0 < a) (bp : 0 < b)
    (approx : 1413*a < 1000*b ∧ 1000*b < 1415*a)
    (z : |4*b*T-1044*a| ≤ a) : False := by
  obtain ⟨u,v⟩ := abs_le.mp z
  rcases le_or_gt T 184 with t|t
  · linarith only [u,approx.2,ap,mul_le_mul_of_nonneg_left t bp.le]
  have p : 185 ≤ T := by omega
  linarith only [v,approx.1,ap,mul_le_mul_of_nonneg_left p bp.le]

end A366724.Dyadic
#print axioms A366724.Dyadic.noninteger
#print axioms A366724.Dyadic.ratio

