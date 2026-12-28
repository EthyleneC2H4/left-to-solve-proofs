import DyadicRatio
namespace A366724.Dyadic
variable {k R E H a b c d r h u v w L : ℤ}

theorem odd_value (e : Even r) (h : ℤ) : 1 ≤ |(261+r)^2-72*h^2| := by
  obtain ⟨i,rfl⟩ := e
  have t : (261+(i+i))^2-72*h^2 = 1+2*(34060+522*i+2*i^2-36*h^2) := by ring
  rw [t,abs_eq_max_neg,le_max_iff]
  omega

theorem size_err (s : Scale k R E L) (p : Three k R E H a b c u v w r h) :
    |6*b*h-(261+r)*a| ≤ 8000*L^2+6*E := by
  rw [mixed p,abs_le]
  obtain ⟨p1,p2⟩ := square_cost s p
  have q := abs_le.mp (short_lag s p.one p.four p.def_r)
  have t := mul_le_mul_of_nonneg_right s.lp (show 0 ≤ L by linarith only [s.lp])
  constructor <;> linarith only [p1,p2,p.one.base,p.two.base,p.four.base,p.one.cost,
    p.two.cost,p.four.cost,s.ep,q.1,q.2,s.lp,t,sq_nonneg h,sq_nonneg r]

theorem size_sum (s : Scale k R E L) (p : Three k R E H a b c u v w r h) :
    |6*b*h+(261+r)*a| ≤ 1600*L*k^2 := by
  have ap : 0 ≤ a := by linarith only [p.one.lo,sq_nonneg k]
  have bp : 0 ≤ b := by linarith only [p.two.lo,sq_nonneg k]
  have lp : 0 ≤ L := by linarith only [s.lp]
  have u1 := short_prod s p
  have u2 := short_lag s p.one p.four p.def_r
  have r1 : |261+r| ≤ 5*L := by
    rw [abs_le] at u2 ⊢
    constructor <;> linarith only [s.lp,u2.1,u2.2]
  have f := mul_le_mul p.two.hi u1 (abs_nonneg h) (by positivity)
  have g := mul_le_mul r1 p.one.hi ap (by positivity)
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul,abs_of_nonneg (show 0 ≤ 6*b by positivity),abs_mul (261+r),abs_of_nonneg ap]
  linarith only [g,f,mul_nonneg lp (sq_nonneg k)]

theorem triple (s : Scale k R E L) (p : Three k R E H a b c u v w r h) :
    k^2 ≤ 60000000*L^3+50000*L*E := by
  have lp : 0 ≤ L := by linarith only [s.lp]
  have ep := s.ep
  have kp : 0 < k^2 := sq_pos_of_pos (by linarith only [s.kp])
  have f := mul_le_mul (size_err s p) (size_sum s p) (abs_nonneg _) (by positivity)
  have g := mul_le_mul (deviation s p) (square_cost s p).2 (sq_nonneg h) (by positivity)
  have x : a^2 ≤ |a^2*((261+r)^2-72*h^2)| := by
    rw [abs_mul,abs_of_nonneg (sq_nonneg _)]
    exact le_mul_of_one_le_right (sq_nonneg _) (odd_value p.ev h)
  have e : a^2*((261+r)^2-72*h^2) =
      -(6*b*h-(261+r)*a)*(6*b*h+(261+r)*a)+36*(b^2-2*a^2)*h^2 := by ring
  rw [e] at x
  have y := x.trans (abs_add_le _ _)
  rw [abs_mul,abs_neg,abs_mul (36*_ : ℤ),abs_mul (36:ℤ),abs_of_nonneg (sq_nonneg h),
    abs_of_pos (by decide : (0:ℤ)<36)] at y
  have lo := pow_le_pow_left₀ kp.le p.one.lo 2
  apply le_of_mul_le_mul_right _ kp
  linarith only [lo,y,f,g,mul_nonneg (pow_nonneg lp 3) kp.le,
    mul_nonneg (mul_nonneg lp ep) kp.le]

end A366724.Dyadic
#print axioms A366724.Dyadic.triple
