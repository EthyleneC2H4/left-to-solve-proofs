import OMAReductions.R_oeis_a366724_R2

/-! Corrected square variables a=X^2-29, b=Y^2-29, c=Z^2-29 at s, 2s, 4s.
    Set r=2a-c and h=XZ-b. R is the initial date and H the scaled step. -/
namespace A366724.Dyadic
variable {k R E H a b c d r h l u v w z L : ℤ}

structure Scale (k R E L : ℤ) : Prop where
  kp : 2048 ≤ k
  rp : 0 ≤ R
  ep : 0 ≤ E
  cap : E ≤ k^2
  lp : 1000 ≤ L
  load : R ≤ L*k^2

structure Point (k R E H a u : ℤ) : Prop where
  lo : k^2 ≤ 2*a
  hi : a ≤ 5*k^2
  eqn : a^2=R+H-u
  base : 0 ≤ u
  cost : u ≤ E

structure Three (k R E H a b c u v w r h : ℤ) : Prop where
  one : Point k R E H a u
  two : Point k R E (2*H) b v
  four : Point k R E (4*H) c w
  def_r : r=2*a-c
  prod : (b+h)^2=(a+29)*(c+29)
  pos : 0 ≤ b+h
  ev : Even r

theorem lag (p : Point k R E H a u) (q : Point k R E (4*H) c w)
    (e : r=2*a-c) : r*(2*a+c)=3*R-4*u+w := by
  rw [e]
  linear_combination 4*p.eqn - q.eqn

theorem close (p : Three k R E H a b c u v w r h) :
    b^2 - 2*a^2 = -R+2*u-v := by
  linear_combination p.two.eqn - 2*p.one.eqn

theorem product (p : Three k R E H a b c u v w r h) :
    h*(2*b+h)=87*a- a*r +841-29*r+R-2*u+v := by
  rw [p.def_r]
  linear_combination p.prod - close p

theorem mixed (p : Three k R E H a b c u v w r h) :
    6*b*h-(261+r)*a=2523-87*r-3*h^2-r^2-2*u+3*v-w := by
  have f : 4*a*r-r^2=3*R-4*u+w := by
    rw [p.def_r]
    linear_combination 4*p.one.eqn - p.four.eqn
  linear_combination 3*product p - f

theorem joined (p : Three k R E H a b c u v w r h)
    (q : Point k R E (8*H) d z) (e : l=2*b-d) :
    4*b*(6*h-l)-1044*a =
      10092-348*r-12*h^2-3*r^2-l^2-12*u+16*v-3*w-z := by
  have f : 4*a*r-r^2=3*R-4*u+w := by
    rw [p.def_r]
    linear_combination 4*p.one.eqn - p.four.eqn
  have g : 4*b*l-l^2=3*R-4*v+z := by
    rw [e]
    linear_combination 4*p.two.eqn - q.eqn
  linear_combination 4*mixed p + f - g

end A366724.Dyadic
#print axioms A366724.Dyadic.product
#print axioms A366724.Dyadic.mixed
#print axioms A366724.Dyadic.joined
