import PeakRational
namespace A366724.Peak.Map

def cubic (x y : ℚ) := x^3-11*x*y^2-450*y^3-29*x+192
def den (x y : ℚ) := 22*x*y+1350*y^2
def num (x y : ℚ) := 3*x^2-11*y^2-29
def tangent (x y : ℚ) := 3*x*(den x y)^2-22*y*den x y*num x y-(11*x+1350*y)*(num x y)^2
def A (x y : ℚ) := -3*x^2+44*y^2+116
def B (x y : ℚ) := -44*x*y+5400*y^2
def C (x y : ℚ) := 66*x^2-8100*x*y-1276
def D (x y : ℚ) := 5400*x^2-484*x*y-19800*y^2-52200
def E (x y : ℚ) := 121*x^2-9900*x*y-607500*y^2
def I (a b c d e : ℚ) := 12*a*e-3*b*d+c^2
def J (a b c d e : ℚ) := 72*a*c*e+9*b*c*d-27*a*d^2-27*b^2*e-2*c^3

def a0 (a b c d e t : ℚ) := a+b*t+c*t^2+d*t^3+e*t^4
def a1 (b c d e t : ℚ) := b+2*c*t+3*d*t^2+4*e*t^3
def a2 (c d e t : ℚ) := c+3*d*t+6*e*t^2
def a3 (d e t : ℚ) := d+4*e*t
def second (x y t : ℚ) := 3*x-22*y*t-(11*x+1350*y)*t^2

theorem projection (x y t : ℚ) :
    a0 (A x y) (B x y) (C x y) (D x y) (E x y) t =
      second x y t^2-4*(num x y-den x y*t)*(1-11*t^2-450*t^3) := by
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
    I (A x y) (B x y) (C x y) (D x y) (E x y) = 1628176 := by
  unfold I A B C D E
  ring

theorem J_eq {x y : ℚ} (h : cubic x y=0) :
    J (A x y) (B x y) (C x y) (D x y) (E x y) = 78456463644800 := by
  unfold J A B C D E
  unfold cubic at h
  linear_combination 2359660032*(x^3-11*x*y^2-29*x-450*y^3-192)*h

end A366724.Peak.Map
#print axioms A366724.Peak.Map.projection
#print axioms A366724.Peak.Map.I_eq
#print axioms A366724.Peak.Map.J_eq
