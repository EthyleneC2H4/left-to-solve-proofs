import OrchidDiff

namespace A366724.Orchid
open Polynomial Polynomial.Bivariate
noncomputable section

structure Rule (f g l r : Poly) : Prop where
  fx : px f=2*l
  fy : py f=0
  gx : px g=0
  gy : py g=2*r

def brace (p f l r : Poly) :=
  f * (py p*along p (px p)-px p*along p (py p)) +
  py p^2 * (px p*l+py p*r)

def evenRel (p f A B : Poly) := py p*A-f*px p*B
def oddRel (p C D : Poly) := py p*C-px p*D

def toLeft (g r A B : Poly) := px A+g*py B+r*B
def toRight (f l A B : Poly) := py A+f*px B+l*B
def toBase (f g l r C D : Poly) := f*px C+g*py D+l*C+r*D
def toPair (C D : Poly) := py C+px D

variable {f g l r : Poly}

theorem brace_id (s : Rule f g l r) (p : Poly) :
    2*px p*brace p f l r =
      py p*along p (cross p f g)-2*along p (py p)*cross p f g := by
  unfold brace along cross
  rw [px_sub,py_sub,px_mul,px_mul,py_mul,py_mul,px_sq,px_sq,py_sq,py_sq,s.fx,s.fy,s.gx,s.gy]
  ring

theorem turn_id (s : Rule f g l r) (p A B : Poly) :
    py p^2*oddRel p (toLeft g r A B) (toRight f l A B) =
      py p*along p (evenRel p f A B)-along p (py p)*evenRel p f A B+
      brace p f l r*B-py p*cross p f g*py B := by
  unfold oddRel toLeft toRight evenRel brace along cross
  simp only [px_sub,py_sub,px_mul,py_mul,s.fx,s.fy]
  ring

theorem back_id (f g l r p C D : Poly) :
    py p^2*evenRel p f (toBase f g l r C D) (toPair C D) =
      f*py p*along p (oddRel p C D)+(l*py p^2-f*along p (py p))*oddRel p C D+
      brace p f l r*D-py p*cross p f g*py D := by
  unfold oddRel toBase toPair evenRel brace along cross
  simp only [px_sub,py_sub,px_mul,py_mul]
  ring

theorem recover_id (p f g A B : Poly) :
    py p^2*(A^2-f*g*B^2)=
      (py p*A+f*px p*B)*evenRel p f A B+f*B^2*cross p f g := by
  unfold cross evenRel
  ring

end
end A366724.Orchid
#print axioms A366724.Orchid.brace_id
#print axioms A366724.Orchid.turn_id
#print axioms A366724.Orchid.back_id
#print axioms A366724.Orchid.recover_id
