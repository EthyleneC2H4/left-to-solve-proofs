import RayCubic
namespace A366724.Ray

def A (x y : ℚ) := -3*x^2+92*y^2+116
def B (x y : ℚ) := -92*x*y+864*y^2
def C (x y : ℚ) := 138*x^2-1296*x*y-2668
def D (x y : ℚ) := 864*x^2-2116*x*y-6624*y^2-8352
def E (x y : ℚ) := 529*x^2-3312*x*y-15552*y^2
def I (a b c d e : ℚ) := 12*a*e-3*b*d+c^2
def J (a b c d e : ℚ) := 72*a*c*e+9*b*c*d-27*a*d^2-27*b^2*e-2*c^3

def a0 (a b c d e t : ℚ) := a+b*t+c*t^2+d*t^3+e*t^4
def a1 (b c d e t : ℚ) := b+2*c*t+3*d*t^2+4*e*t^3
def a2 (c d e t : ℚ) := c+3*d*t+6*e*t^2
def a3 (d e t : ℚ) := d+4*e*t
def second (x y t : ℚ) := 3*x-46*y*t-(23*x+216*y)*t^2

theorem projection (x y t : ℚ) :
    a0 (A x y) (B x y) (C x y) (D x y) (E x y) t =
      second x y t^2-4*(num x y-den x y*t)*(1-23*t^2-72*t^3) := by
  unfold a0 A B C D E second num den
  ring

theorem I_shift (a b c d e t : ℚ) :
    I (a0 a b c d e t) (a1 b c d e t) (a2 c d e t) (a3 d e t) e=I a b c d e := by
  unfold I a0 a1 a2 a3
  ring

theorem J_shift (a b c d e t : ℚ) :
    J (a0 a b c d e t) (a1 b c d e t) (a2 c d e t) (a3 d e t) e=J a b c d e := by
  unfold J a0 a1 a2 a3
  ring

theorem I_eq (x y : ℚ) :
    I (A x y) (B x y) (C x y) (D x y) (E x y) = 7118224 := by
  unfold I A B C D E
  ring

theorem J_eq {x y : ℚ} (h : cubic x y=0) :
    J (A x y) (B x y) (C x y) (D x y) (E x y) = 1273482494336 := by
  unfold J A B C D E
  unfold cubic at h
  linear_combination 39441600*(x^3-23*x*y^2-29*x-72*y^3-192)*h

end A366724.Ray
#print axioms A366724.Ray.projection
#print axioms A366724.Ray.I_eq
#print axioms A366724.Ray.J_eq
