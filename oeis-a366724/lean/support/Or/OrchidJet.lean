import OrchidEval

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section

def evenLine (A B : Poly) (x y u v : ℂ → ℂ) := line A x y + line B x y * u * v
def oddLine (C D : Poly) (x y u v : ℂ → ℂ) := line C x y * u + line D x y * v

structure At (f g l r : Poly) (x y u v : ℂ → ℂ) (z : ℂ) : Prop where
  a : HasDerivAt x (u z) z
  b : HasDerivAt y (v z) z
  c : HasDerivAt u (line l x y z) z
  d : HasDerivAt v (line r x y z) z
  e : line f x y z=u z^2
  h : line g x y z=v z^2

variable {f g l r : Poly} {x y u v : ℂ → ℂ} {z : ℂ}

theorem At.turn (s : At f g l r x y u v z) (A B : Poly) :
    deriv (evenLine A B x y u v) z=
      oddLine (toLeft g r A B) (toRight f l A B) x y u v z := by
  have e := (line_deriv A s.a s.b).add (((line_deriv B s.a s.b).mul s.c).mul s.d)
  rw [evenLine,e.deriv]
  simp only [oddLine,toLeft,toRight,line_add,line_mul,Pi.add_apply,Pi.mul_apply,s.e,s.h]
  ring

theorem At.back (s : At f g l r x y u v z) (C D : Poly) :
    deriv (oddLine C D x y u v) z=
      evenLine (toBase f g l r C D) (toPair C D) x y u v z := by
  have e := ((line_deriv C s.a s.b).mul s.c).add ((line_deriv D s.a s.b).mul s.d)
  rw [oddLine,e.deriv]
  simp only [evenLine,toBase,toPair,line_add,line_mul,Pi.add_apply,Pi.mul_apply,s.e,s.h]
  ring

theorem At.factor (s : At f g l r x y u v z) (p : Poly) :
    line (cross p f g) x y z=
      deriv (line p x y) z*(line (px p) x y z*u z-line (py p) x y z*v z) := by
  rw [(line_deriv p s.a s.b).deriv]
  simp only [cross,line_sub,line_mul,line_pow,Pi.sub_apply,Pi.mul_apply,Pi.pow_apply,s.e,s.h]
  ring

end
end A366724.Orchid
#print axioms A366724.Orchid.At.turn
#print axioms A366724.Orchid.At.back
#print axioms A366724.Orchid.At.factor
