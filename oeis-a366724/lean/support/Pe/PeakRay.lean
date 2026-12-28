import PeakMap
import PeakDescent
namespace A366724.Peak

def value (a : ℚ) := (a-1)*(a^3+3*a^2-10*a+72)

theorem affine (h : Exhausted) (x y : ℚ) :
    x^3-11*x*y^2-450*y^3-29*x+192 ≠ 0 := by
  intro z
  obtain ⟨p,q,u⟩ := Map.any_point (x:=x) (y:=y) z
  exact empty h p q u

theorem identity (a m : ℚ) : value a+value (a+5*m+m)-2*value (a+5*m)=
    -2*m*Map.cubic (2*a+1+7*m/2) (m/2) := by
  unfold value Map.cubic
  ring

theorem no_jump (h : Exhausted) (a m : ℚ) (n : m ≠ 0) :
    value a+value (a+5*m+m)≠2*value (a+5*m) := by
  intro e
  have t := identity a m
  rw [e,sub_self] at t
  exact affine h _ _ ((mul_eq_zero.mp t.symm).resolve_left (mul_ne_zero (by norm_num) n))

end A366724.Peak
#print axioms A366724.Peak.affine
#print axioms A366724.Peak.no_jump

