import MoveBase
namespace A366724.Ray
open A366724.Moving

def cubic {R : Type} [CommRing R] (x y : R) := x^3-23*x*y^2-72*y^3-29*x+192
def other {R : Type} [CommRing R] (x y : R) := x^3-47*x*y^2-144*y^3-29*x+192

theorem face3 (a m : ℕ) :
    P a + P (a+3*m+m)-2*P (a+3*m) = -(m:ℤ)*cubic (2*a+1+(m:ℤ)) m := by
  unfold P cubic
  push_cast
  ring

theorem face2 (a m : ℕ) :
    2*(P a + P (a+2*m+m)-2*P (a+2*m)) = -(m:ℤ)*other (2*a+1-(m:ℤ)) m := by
  unfold P other
  push_cast
  ring

def den {R : Type} [CommRing R] (x y : R) := 46*x*y+216*y^2
def num {R : Type} [CommRing R] (x y : R) := 3*x^2-23*y^2-29
def tangent {R : Type} [CommRing R] (x y : R) :=
  3*x*(den x y)^2-46*y*den x y*num x y-(23*x+216*y)*(num x y)^2

theorem local5 : ∀ i j : Fin 5, cubic (i.val:ZMod 5) j.val = 0 →
    tangent (i.val:ZMod 5) j.val ≠ 0 := by decide +kernel

theorem no_flex_int {x y : ℤ} (f : cubic x y=0) : tangent x y≠0 := by
  intro z
  have a := congrArg (fun t : ℤ ↦ (t:ZMod 5)) f
  have b := congrArg (fun t : ℤ ↦ (t:ZMod 5)) z
  unfold cubic at a
  unfold tangent num den at b
  push_cast at a b
  have t := local5 ⟨(x:ZMod 5).val,(x:ZMod 5).val_lt⟩
    ⟨(y:ZMod 5).val,(y:ZMod 5).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at t
  exact t a b

theorem no_flex {x y : ℤ} (f : cubic x y=0) :
    tangent (x:ℚ) (y:ℚ)≠0 := by
  have z := no_flex_int f
  unfold tangent num den at *
  exact_mod_cast z

end A366724.Ray
#print axioms A366724.Ray.face3
#print axioms A366724.Ray.face2
#print axioms A366724.Ray.no_flex
