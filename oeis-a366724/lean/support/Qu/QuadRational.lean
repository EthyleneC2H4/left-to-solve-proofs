import QuadUnique
namespace A366724.Planes
variable {A B C D : ℚ}

def Section (A B C D : ℚ) : Prop :=
  ∃ p q : Form, ∀ x y z t : ℚ, A*x+B*y+C*z=D*t →
    quartic t x-2*quartic t y+quartic t z = p.eval x y z t*q.eval x y z t

theorem cast_iff (a b c d : ℤ) :
    Section a b c d ↔ Factors 1 a b c d := by
  unfold Section Factors
  norm_num

theorem rescale {w : ℚ} (t : w ≠ 0) :
    Section (A*w) (B*w) (C*w) (D*w) ↔ Section A B C D := by
  have h (x y z t' : ℚ) : A*w*x+B*w*y+C*w*z=D*w*t' ↔ A*x+B*y+C*z=D*t' := by
    rw [show A*w*x+B*w*y+C*w*z=(A*x+B*y+C*z)*w by ring,
        show D*w*t'=D*t'*w by ring]
    exact mul_left_inj' t
  simp only [Section,h]

theorem denominator (a b c d : ℚ) :
    ∃ w : ℚ, w ≠ 0 ∧ ∃ i j k l : ℤ, a*w=i ∧ b*w=j ∧ c*w=k ∧ d*w=l := by
  have e (x : ℚ) : x*x.den=x.num :=
    ((div_eq_iff (show (x.den:ℚ) ≠ 0 by exact_mod_cast x.den_nz)).mp x.num_div_den).symm
  have ap := a.den_pos
  have bp := b.den_pos
  have cp := c.den_pos
  have dp := d.den_pos
  refine ⟨(a.den:ℚ)*b.den*c.den*d.den,by positivity,
    a.num*b.den*c.den*d.den,b.num*a.den*c.den*d.den,c.num*a.den*b.den*d.den,
    d.num*a.den*b.den*c.den,?_⟩
  push_cast
  rw [← e a,← e b,← e c,← e d]
  exact ⟨by ring,by ring,by ring,by ring⟩

theorem rational_iff : Section A B C D ↔ A=C ∧ B= -2*C ∧ D=0 ∧ C≠0 := by
  obtain ⟨w,n,i,j,k,l,a,b,c,d⟩ := denominator A B C D
  rw [← rescale n,a,b,c,d,cast_iff,iff_plane]
  have x : (A=C ∧ B= -2*C ∧ D=0 ∧ C≠0) ↔
      A*w=C*w ∧ B*w= -2*(C*w) ∧ D*w=0 ∧ C*w ≠ 0 := by
    rw [← mul_assoc (-2:ℚ),mul_left_inj' n,mul_left_inj' n]
    simp [n]
  rw [x,a,b,c,d]
  norm_cast

theorem avoidance {x y z : ℚ} (off : x+z ≠ 2*y)
    (onPlane : A*x+B*y+C*z=D) : ¬Section A B C D := by
  intro h
  obtain ⟨rfl,rfl,rfl,k⟩ := rational_iff.mp h
  apply off
  apply mul_left_cancel₀ k
  linarith only [onPlane]

end A366724.Planes
#check @A366724.Planes.rational_iff
#print axioms A366724.Planes.rational_iff
#print axioms A366724.Planes.avoidance
