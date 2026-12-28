import RayQuartic
namespace A366724.Ray
variable {a b c d e s x y : ℚ}

def cov (a b c : ℚ) := 8*a*c-3*b^2
def cov3 (a b c d : ℚ) := 8*a^2*d-4*a*b*c+b^3

theorem syzygy (a b c d e : ℚ) :
    -(cov a b c)^3 + 48*a^2*cov a b c*I a b c d e - 64*a^3*J a b c d e =
      27*(cov3 a b c d)^2 := by
  unfold cov cov3 I J
  ring

def Curve (x y : ℚ) : Prop := y^2=x^3+5*x^2-148288*x-737216192
def Empty : Prop := ∀ x y : ℚ, ¬ Curve x y

theorem scaled {A B s : ℚ} (sp : s ≠ 0)
    (h : -A^3+48*(s^2)^2*A*7118224-64*(s^2)^3*1273482494336=27*B^2) :
    Curve (-A/(48*s^2)-5/3) (B/(64*s^3)) := by
  unfold Curve
  field_simp
  linarith only [h]

theorem point (u : a=s^2) (sp : s ≠ 0)
    (p : I a b c d e=7118224) (q : J a b c d e=1273482494336) :
    ∃ X Y : ℚ, Curve X Y := by
  subst a
  have v := syzygy (s^2) b c d e
  rw [p,q] at v
  exact ⟨_,_,scaled sp v⟩

theorem reach (k : cubic x y=0) (u : den x y ≠ 0) (z : tangent x y ≠ 0) :
    ∃ X Y : ℚ, Curve X Y := by
  let t := num x y/den x y
  have r : den x y*t=num x y := mul_div_cancel₀ _ u
  have e : a0 (A x y) (B x y) (C x y) (D x y) (E x y) t=(second x y t)^2 := by
    rw [projection,r,sub_self,mul_zero,zero_mul,sub_zero]
  have g : second x y t ≠ 0 := by
    have f : second x y t*den x y ^ 2 = tangent x y := by
      unfold second t tangent
      field_simp
    exact fun j ↦ z (by rw [← f,j,zero_mul])
  exact point e g ((I_shift _ _ _ _ _ _).trans (I_eq x y))
    ((J_shift _ _ _ _ _ _).trans (J_eq k))

end A366724.Ray
#print axioms A366724.Ray.syzygy
#print axioms A366724.Ray.reach
