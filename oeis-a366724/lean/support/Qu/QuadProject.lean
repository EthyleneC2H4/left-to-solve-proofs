import QuadAll
namespace A366724.Planes

/-- A rational quadratic form in four homogeneous coordinates. -/
structure Form where
  xx : ℚ
  xy : ℚ
  xz : ℚ
  xt : ℚ
  yy : ℚ
  yz : ℚ
  yt : ℚ
  zz : ℚ
  zt : ℚ
  tt : ℚ

def Form.eval (p : Form) (x y z t : ℚ) :=
  p.xx*x^2+p.xy*x*y+p.xz*x*z+p.xt*x*t+p.yy*y^2+p.yz*y*z+
    p.yt*y*t+p.zz*z^2+p.zt*z*t+p.tt*t^2

def Form.flip (p : Form) : Form :=
  ⟨p.zz,p.yz,p.xz,p.zt,p.yy,p.xy,p.yt,p.xx,p.xt,p.tt⟩

def Form.flipY (p : Form) : Form :=
  ⟨p.xx,p.xz,p.xy,p.xt,p.zz,p.yz,p.zt,p.yy,p.yt,p.tt⟩

def Form.flipT (p : Form) : Form :=
  ⟨p.xx,p.xy,p.xt,p.xz,p.yy,p.yt,p.yz,p.tt,p.zt,p.zz⟩

theorem Form.rev (p : Form) (x y z t : ℚ) : p.flip.eval x y z t=p.eval z y x t := by
  simp only [Form.flip,Form.eval]
  ring

theorem Form.revY (p : Form) (x y z t : ℚ) : p.flipY.eval x y z t=p.eval x z y t := by
  simp only [Form.flipY,Form.eval]
  ring

theorem Form.revT (p : Form) (x y z t : ℚ) : p.flipT.eval x y z t=p.eval x y t z := by
  simp only [Form.flipT,Form.eval]
  ring

def Form.substitute (p : Form) (D a b c : ℚ) : Quad :=
  ⟨p.xx*D^2+p.xz*D*a+p.zz*a^2,
   p.xy*D^2+p.xz*D*b+p.yz*D*a+2*p.zz*a*b,
   p.yy*D^2+p.yz*D*b+p.zz*b^2,
   p.xt*D^2+p.xz*D*c+2*p.zz*a*c+p.zt*D*a,
   p.yt*D^2+p.yz*D*c+2*p.zz*b*c+p.zt*D*b,
   p.zz*c^2+p.zt*D*c+p.tt*D^2⟩

theorem Form.specialize (p : Form) (D a b c x y : ℚ) :
    (p.substitute D a b c).eval x y=p.eval (D*x) (D*y) (a*x+b*y+c) D := by
  simp only [Form.substitute,Form.eval,Quad.eval]
  ring

def Factors (s A B C D : ℤ) : Prop :=
  ∃ p q : Form, ∀ x y z t : ℚ, A*x+B*y+C*z=D*t →
    quartic t x-(1+s)*quartic t y+s*quartic t z = p.eval x y z t*q.eval x y z t

variable {s A B C D : ℤ}

theorem Factors.chart (h : Factors s A B C D) : Splits s C (-A) (-B) D := by
  obtain ⟨p,q,e⟩ := h
  refine ⟨p.substitute C (-A) (-B) D,q.substitute C (-A) (-B) D,?_⟩
  intro x y
  rw [p.specialize,q.specialize,sectionAt,Int.cast_neg,Int.cast_neg]
  exact e _ _ _ _ (by ring)

theorem Factors.reverse (h : Factors 1 A B C D) : Factors 1 C B A D := by
  obtain ⟨p,q,e⟩ := h
  refine ⟨p.flip,q.flip,?_⟩
  intro x y z t w
  rw [p.rev,q.rev,← e z y x t (by linarith only [w])]
  push_cast
  ring

theorem Factors.middle (h : Factors 1 A B C D) : Factors (-2) A C B D := by
  obtain ⟨p,q,e⟩ := h
  refine ⟨p.flipY,q.flipY,?_⟩
  intro x y z t w
  rw [p.revY,q.revY,← e x z y t (by linarith only [w])]
  push_cast
  ring

end A366724.Planes
#print axioms A366724.Planes.Factors.chart
#print axioms A366724.Planes.Factors.middle
