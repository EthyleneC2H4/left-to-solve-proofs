import DyadicBase
namespace A366724.Dyadic
variable {k R E H a b c d r h l u v w z L : ℤ}

theorem short_lag (s : Scale k R E L) (p : Point k R E H a u)
    (q : Point k R E (4*H) c w) (e : r=2*a-c) : |r| ≤ 4*L := by
  have low : k^2 ≤ 2*a+c := by linarith only [p.lo,q.lo,sq_nonneg k]
  have f := mul_le_mul_of_nonneg_left low (abs_nonneg r)
  have g : 0 < k^2 := sq_pos_of_pos (by linarith only [s.kp])
  have bound : |r| * (2*a+c) ≤ 4*L*k^2 := by
    rw [← abs_of_pos (g.trans_le low),← abs_mul,lag p q e,abs_le]
    have m := mul_le_mul_of_nonneg_right s.lp g.le
    constructor <;> linarith only [m,p.base,p.cost,q.base,q.cost,s.rp,s.cap,s.load,g]
  apply le_of_mul_le_mul_right _ g
  exact f.trans bound

theorem short_prod (s : Scale k R E L) (p : Three k R E H a b c u v w r h) :
    |h| ≤ 50*L := by
  have g : 0 < k^2 := sq_pos_of_pos (by linarith only [s.kp])
  have low : k^2 ≤ 2*(2*b+h) := by linarith only [p.two.lo,p.pos]
  have t : 0 < 2*b+h := by linarith only [low,g]
  have u1 := short_lag s p.one p.four p.def_r
  have rk := abs_le.mp u1
  have ra := mul_le_mul u1 p.one.hi (show 0 ≤ a by linarith only [g,p.one.lo])
    (show 0 ≤ 4*L by linarith only [s.lp])
  rw [mul_comm,← abs_of_nonneg (show 0 ≤ a by linarith only [g,p.one.lo]),← abs_mul,abs_le] at ra
  have s1 := mul_le_mul_of_nonneg_right s.lp g.le
  have s2 := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by decide : (0:ℤ) ≤ 2048) s.kp 2)
    (show 0 ≤ L by linarith only [s.lp])
  have f : |h| * (2*b+h) ≤ 25*L*k^2 := by
    rw [← abs_of_pos t,← abs_mul,product p,abs_le]
    constructor <;> linarith only [p.one.lo,p.one.hi,p.one.base,p.one.cost,p.two.base,
      p.two.cost,s.cap,s.load,s.rp,s.lp,ra.1,ra.2,rk.1,rk.2,s1,s2,g]
  apply le_of_mul_le_mul_right _ g
  linarith only [mul_le_mul_of_nonneg_left low (abs_nonneg h),f]

theorem square_cost (s : Scale k R E L) (p : Three k R E H a b c u v w r h) :
    r^2 ≤ 16*L^2 ∧ h^2 ≤ 2500*L^2 := by
  have g := pow_le_pow_left₀ (abs_nonneg _) (short_lag s p.one p.four p.def_r) 2
  have q := pow_le_pow_left₀ (abs_nonneg _) (short_prod s p) 2
  rw [sq_abs] at g q
  constructor <;> linarith only [g,q]

end A366724.Dyadic
#print axioms A366724.Dyadic.square_cost
