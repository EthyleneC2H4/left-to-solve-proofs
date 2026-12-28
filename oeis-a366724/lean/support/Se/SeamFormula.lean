import LiltDelta

namespace A366724.Seam
open Lilt
noncomputable section
variable {F : Type} [CommRing F]

def d1 (b c y : F) := -2*b*y-4*c*y^2
def d2 (a b c y : F) := (b^2-4*a*c)*y^2-4*c*y
def n1 (a b y : F) := 1+2*a*y+b*y^2
def n2 (b c y : F) := b*y+2*c*y^2

def qterm (x d e : F) := 1+d*x+e*x^2
def pterm (x w y u n m : F) := y+n*x+m*x^2+2*w*u

def skew (x y d e n m : F) := (n-y*d)+2*(m-y*e)*x+(m*d-n*e)*x^2
def fine (a b c x d e : F) :=
  1+(2*a-d)*x+3*(b-e)*x^2+(4*c+b*d-2*a*e)*x^3+(2*c*d-b*e)*x^4

theorem bottom (a b c x y : F) :
    base a b c x y=qterm x (d1 b c y) (d2 a b c y) := by
  unfold base qterm d1 d2
  ring

theorem top (a b c x w y u : F) :
    shift a b c x w y u=pterm x w y u (n1 a b y) (n2 b c y) := by
  unfold shift mix pterm n1 n2
  ring

theorem first (a b c x y : F) :
    dm a b c x y*base a b c x y - db a b c x y*mix a b c x y =
      skew x y (d1 b c y) (d2 a b c y) (n1 a b y) (n2 b c y) := by
  unfold dm db base mix skew d1 d2 n1 n2
  ring

theorem second (a b c x y : F) :
    Lilt.slope a b c x*base a b c x y - 2*rhs a b c x*db a b c x y =
      fine a b c x (d1 b c y) (d2 a b c y) := by
  unfold Lilt.slope rhs curve base db fine d1 d2
  ring

def addition (a b c x w y u : F) :=
    w*skew x y (d1 b c y) (d2 a b c y) (n1 a b y) (n2 b c y)+
    u*fine a b c x (d1 b c y) (d2 a b c y)

theorem combine {a b c x w y u z v : F}
    (f : w^2=rhs a b c x)
    (g : base a b c x y*z=shift a b c x w y u)
    (h : db a b c x y*w*z+base a b c x y*v=dm a b c x y*w+Lilt.slope a b c x*u) :
    base a b c x y^2 * v=addition a b c x w y u := by
  rw [addition,← first,← second,← f]
  unfold shift at g
  linear_combination base a b c x y*h - db a b c x y*w*g

end
end A366724.Seam
#print axioms A366724.Seam.first
#print axioms A366724.Seam.second
#print axioms A366724.Seam.combine

