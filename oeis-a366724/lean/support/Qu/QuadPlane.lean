import QuadInteger

namespace A366724.Planes
variable {R : Type} [CommRing R]

def quartic (D x : R) := x^4-58*D^2*x^2+768*D^3*x
def gradient (D x : R) := 4*x^3-116*D^2*x+768*D^3
def hessian (D x : R) := 6*x^2-58*D^2

def along (D u v : R) : Fourth R :=
  ⟨u^4,4*u^3*v,hessian D v*u^2,gradient D v*u,quartic D v⟩

def together (s : R) (x y z : Fourth R) : Fourth R :=
  ⟨x.a-(1+s)*y.a+s*z.a,x.b-(1+s)*y.b+s*z.b,x.c-(1+s)*y.c+s*z.c,
    x.d-(1+s)*y.d+s*z.d,x.e-(1+s)*y.e+s*z.e⟩

def sectionAt (s D a b c x y : R) :=
  quartic D (D*x)-(1+s)*quartic D (D*y)+s*quartic D (a*x+b*y+c)

def slice (s D a b c l x t y : R) : Fourth R :=
  together s (along D (D*l) (D*x)) (along D (D*t) (D*y))
    (along D (a*l+b*t) (a*x+b*y+c))

theorem univariate (D u v t : R) : value (along D u v) t=quartic D (u*t+v) := by
  simp only [value,along,quartic,gradient,hessian]
  ring

theorem valuation (s t : R) (x y z : Fourth R) :
    value (together s x y z) t=value x t-(1+s)*value y t+s*value z t := by
  simp only [value,together]
  ring

theorem line_value (s D a b c l x t y u : R) :
    value (slice s D a b c l x t y) u = sectionAt s D a b c (l*u+x) (t*u+y) := by
  simp only [slice,valuation,univariate,sectionAt]
  rw [show (D*l)*u+D*x=D*(l*u+x) by ring,show D*t*u+D*y=D*(t*u+y) by ring,
    show (a*l+b*t)*u+(a*x+b*y+c)=a*(l*u+x)+b*(t*u+y)+c by ring]

theorem map_slice (s D a b c l x t y : ℤ) :
    promote (fun n : ℤ ↦ (n:R)) (slice s D a b c l x t y) =
      slice (s:R) D a b c l x t y := by
  simp only [promote,slice,together,along,quartic,gradient,hessian]
  push_cast
  rfl

structure Quad where
  h : ℚ
  i : ℚ
  j : ℚ
  l : ℚ
  m : ℚ
  n : ℚ

def Quad.eval (p : Quad) (x y : ℚ) :=
  p.h*x^2+p.i*x*y+p.j*y^2+p.l*x+p.m*y+p.n

def Quad.cut (p : Quad) (l x t y : ℚ) : Tri :=
  ⟨p.h*l^2+p.i*l*t+p.j*t^2,2*p.h*l*x+p.i*(l*y+t*x)+2*p.j*t*y+p.l*l+p.m*t,
    p.eval x y⟩

theorem Quad.on_line (p : Quad) (l x t y u : ℚ) :
    p.eval (l*u+x) (t*u+y)=triVal (p.cut l x t y) u := by
  simp only [Quad.cut,Quad.eval,triVal]
  ring

def Splits (s D a b c : ℤ) : Prop := ∃ p q : Quad,
  ∀ x y : ℚ, sectionAt (s:ℚ) D a b c x y=p.eval x y*q.eval x y

variable {s D a b c : ℤ} {p q : Quad}

theorem restriction
    (eq : ∀ x y : ℚ, sectionAt (s:ℚ) D a b c x y=p.eval x y*q.eval x y)
    (l x t y : ℤ) :
    Over (slice s D a b c l x t y) (p.cut l x t y) (q.cut l x t y) := by
  unfold Over
  rw [map_slice]
  apply identify
  intro u
  rw [line_value,eq,quart,p.on_line,q.on_line]

theorem Splits.test (h : Splits s D a b c) (l x t y : ℤ) :
    ∃ z : F, rootPoly (slice (s:F) D a b c l x t y) z=0 := by
  obtain ⟨p,q,e⟩ := h
  simpa only [map_slice] using (restriction e l x t y).mod_root

end A366724.Planes
#print axioms A366724.Planes.restriction
#print axioms A366724.Planes.Splits.test
