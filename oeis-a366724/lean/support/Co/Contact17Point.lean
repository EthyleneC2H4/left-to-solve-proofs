import SeriesLocal

namespace A366724.Jet
open Series
variable {i : Fin 4} {y z x s : ℝ}

noncomputable def fee (s : ℝ) := 192+48*s

noncomputable def raw (i : Fin 4) (y z x s : ℝ) :=
  x^4-58*x^2+4*fee s*x-y^4*(1+abscissa i*z)

structure Point (i : Fin 4) (y z x s : ℝ) : Prop where
  fine : Fine y z
  xp : 0 ≤ x
  cap : x ≤ 4*y
  price : |fee s| ≤ 1000
  err : |raw i y z x s| ≤ 100000

namespace Point
variable (p : Point i y z x s)
include p

theorem terms :
    10^120*|y^3*(F i z^4-(1+abscissa i*z))| ≤ z^2 ∧
    10^120*|y*(F i z*L i z-1)| ≤ z^2 ∧
    10^120*|F i z^2*H i z-1| ≤ z^2 := by
  have f := shape p.fine i
  have q := p.fine.yp
  have b := p.fine.zp
  rw [abs_mul (y^3),abs_of_pos (show 0 < y^3 by positivity),abs_mul y,abs_of_pos q]
  refine ⟨?_,?_,?_⟩
  · linarith only [mul_le_mul_of_nonneg_left f.fourth (show 0 ≤ y^3 by positivity),
      p.fine.triple,show 0 ≤ y^3*z^19 by positivity]
  · linarith only [mul_le_mul_of_nonneg_left f.dual q.le,p.fine.simple,
      show 0 ≤ y*z^9 by positivity]
  linarith only [f.square,p.fine.third,show 0 ≤ z^3 by positivity]

theorem rough : y*|x-y*F i z| ≤ 10^7 := by
  have fp := (shape p.fine i).main.1
  have xp := p.xp
  have yp := p.fine.yp
  have y1 : 1 ≤ y := by linarith only [p.fine.large]
  have y2 : y ≤ y^2 := by nlinarith only [y1]
  have z2 : z^2 ≤ 1 := by nlinarith only [p.fine.zp,p.fine.small]
  have p1 : |y^3*(F i z^4-(1+abscissa i*z))| ≤ 1 :=
    by linarith only [p.terms.1,z2]
  have e1 := abs_le.mp p1
  have e2 := abs_le.mp p.price
  have e3 := abs_le.mp p.err
  unfold raw at e3
  have u : |x^4-(y*F i z)^4| ≤ 10^6*y^2 := by
    rw [abs_le]
    constructor <;> linarith only [mul_le_mul_of_nonneg_left e1.1 yp.le,
      mul_le_mul_of_nonneg_left e1.2 yp.le,mul_le_mul_of_nonneg_right e2.1 xp,
      mul_le_mul_of_nonneg_right e2.2 xp,e3,p.cap,xp,y1,y2,sq_nonneg x,
      pow_le_pow_left₀ xp p.cap 2]
  have v : y^3 ≤ 8*((x+y*F i z)*(x^2+(y*F i z)^2)) := by
    have q : 0 ≤ F i z := by linarith only [fp]
    have z3 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀
      (show 0 ≤ (1:ℝ)/2 by norm_num) fp 3) (show 0 ≤ y^3 by positivity)
    linarith only [z3,show 0 ≤ x^3 by positivity,show 0 ≤ x*(y*F i z)^2 by positivity,
      show 0 ≤ y*F i z*x^2 by positivity]
  rw [show x^4-(y*F i z)^4=(x-y*F i z)*((x+y*F i z)*(x^2+(y*F i z)^2)) by ring,
      abs_mul,abs_of_nonneg (by linarith only [v,show 0 ≤ y^3 by positivity] :
      0 ≤ (x+y*F i z)*(x^2+(y*F i z)^2))] at u
  apply le_of_mul_le_mul_right _ (show 0 < y^2 by positivity)
  linarith only [u,mul_le_mul_of_nonneg_left v (abs_nonneg (x-y*F i z)),sq_nonneg y]

end Point
end A366724.Jet
#print axioms A366724.Jet.Point.terms
#print axioms A366724.Jet.Point.rough
