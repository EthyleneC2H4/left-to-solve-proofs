import ArkRational
import RayMap

namespace A366724.Ark
theorem obstruction (h : Exhausted) : Ray.Empty := empty h

theorem affine (h : Exhausted) (x y : ℚ) :
    x^3-23*x*y^2-72*y^3-29*x+192 ≠ 0 := by
  intro e
  have z : Plane.pol x y 1=0 := by simp [Plane.pol,e]
  obtain ⟨u,w⟩ := Plane.safe z
  have t : Ray.tangent x y ≠ 0 := by
    simpa only [Plane.tangent,Plane.b,Plane.a,Ray.tangent,Ray.num,Ray.den,one_pow,mul_one] using w
  obtain ⟨a,b,q⟩ := Ray.reach (x:=x) (y:=y) e u t
  exact obstruction h a b q

theorem no_jump (h : Exhausted) (a m : ℕ) (z : 0 < m) :
    Moving.P a+Moving.P (a+3*m+m) ≠ 2*Moving.P (a+3*m) := by
  intro e
  have t := Ray.face3 a m
  rw [e,sub_self] at t
  have u := (mul_eq_zero.mp t.symm).resolve_left (show -(m:ℤ) ≠ 0 by omega)
  apply affine h (2*a+1+m) m
  unfold Ray.cubic at u
  exact_mod_cast u

end A366724.Ark
#print axioms A366724.Ark.affine
#print axioms A366724.Ark.no_jump
