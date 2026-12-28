import DyadicRatio
namespace A366724.Dyadic
variable {k R E H a b c d r h l u v w z L : ℤ}

theorem small_error (s : Scale k R E L) (p : Three k R E H a b c u v w r h)
    (q : Point k R E (8*H) d z) (e : l=2*b-d) :
    |4*b*(6*h-l)-1044*a| ≤ 31000*L^2+32*E := by
  have q' : Point k R E (4*(2*H)) d z := by rwa [show 4*(2*H)=8*H by ring]
  have r1 := abs_le.mp (short_lag s p.one p.four p.def_r)
  have l2 := pow_le_pow_left₀ (abs_nonneg _) (short_lag s p.two q' e) 2
  rw [sq_abs] at l2
  obtain ⟨f,g⟩ := square_cost s p
  have t := mul_le_mul_of_nonneg_right s.lp (show 0 ≤ L by linarith only [s.lp])
  rw [joined p q e,abs_le]
  constructor <;> linarith only [s.ep,p.one.base,p.two.base,p.four.base,q.base,
    p.one.cost,p.two.cost,p.four.cost,q.cost,s.lp,r1.1,r1.2,f,g,l2,t,
    sq_nonneg r,sq_nonneg h,sq_nonneg l]

theorem four (s : Scale k R E L) (p : Three k R E H a b c u v w r h)
    (q : Point k R E (8*H) d z) (sl : 1000*L ≤ k) (fee : 1000*E ≤ k^2) :
    False := by
  have kp : 0 < k^2 := sq_pos_of_pos (by linarith only [s.kp])
  have g := small_error s p q (l:=2*b-d) rfl
  have t := pow_le_pow_left₀ (show 0 ≤ 1000*L by linarith only [s.lp]) sl 2
  apply noninteger (T:=6*h-(2*b-d)) (by linarith only [kp,p.one.lo])
    (by linarith only [kp,p.two.lo]) (ratio s p sl)
  linarith only [g,fee,t,p.one.lo,kp]

end A366724.Dyadic
#print axioms A366724.Dyadic.small_error
#print axioms A366724.Dyadic.four

