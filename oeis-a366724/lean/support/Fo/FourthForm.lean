import BinomialMix
namespace A366724.Fourth
noncomputable def p (x : ℝ) := (1)*x^0+((1/4))*x^1+((-3/32))*x^2+((7/128))*x^3+((-77/2048))*x^4+((231/8192))*x^5+((-1463/65536))*x^6+((4807/262144))*x^7+((-129789/8388608))*x^8+((447051/33554432))*x^9
noncomputable def u (x : ℝ) := ((1/4))*x^1+((-9/32))*x^2+((49/128))*x^3+((-1155/2048))*x^4+((7161/8192))*x^5+((-92169/65536))*x^6+((610489/262144))*x^7+((-33096195/8388608))*x^8+((228443061/33554432))*x^9
noncomputable def v (x : ℝ) := ((3/8))*x^2+((-63/64))*x^3+((77/32))*x^4+((-24255/4096))*x^5+((121429/8192))*x^6+((-4946403/131072))*x^7+((25568433/262144))*x^8+((-4284983835/16777216))*x^9
noncomputable def w (x : ℝ) := ((21/64))*x^3+((-693/512))*x^4+((17325/4096))*x^5+((-197505/16384))*x^6+((4340721/131072))*x^7+((-188064261/2097152))*x^8+((4056987825/16777216))*x^9

def quad {R : Type} [CommRing R] (a b c : R) := 252*a*c-147*b^2+127*c^2

noncomputable def q (x : ℝ) := 1-x/4+5*x^2/32

set_option maxHeartbeats 1500000 in
theorem polynomial (x : ℝ) : Powers.head Powers.quarter 10 x = p x := by
  norm_num [Powers.head,Finset.sum_range_succ,Powers.c,Powers.quarter,Powers.coeff,p]

theorem stencil (x : ℝ) :
    u x = p (2*x)-p x ∧ v x=p x+p (2*x)-p 0-p (3*x) ∧
    w x=p (3*x)-3*p (2*x)+3*p x-p 0 := by
  unfold u v w p
  constructor
  · ring
  constructor <;> ring

theorem bias (x : ℝ) :
    q (2*x)-q x=15*x^2/32-x/4 ∧ q x+q (2*x)-q 0-q (3*x)= -5*x^2/8 ∧
    q (3*x)-3*q (2*x)+3*q x-q 0 = 0 := by
  unfold q
  constructor
  · ring
  constructor <;> ring

end A366724.Fourth
#print axioms A366724.Fourth.polynomial
#print axioms A366724.Fourth.stencil

