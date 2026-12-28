import PeakQuartic
namespace A366724.Peak.Map
variable {a b c d e s x y : ℚ}

def cov (a b c : ℚ) := 8*a*c-3*b^2
def cov3 (a b c d : ℚ) := 8*a^2*d-4*a*b*c+b^3

theorem syzygy (a b c d e : ℚ) :
    -(cov a b c)^3 + 48*a^2*cov a b c*I a b c d e - 64*a^3*J a b c d e =
      27*(cov3 a b c d)^2 := by
  unfold cov cov3 I J
  ring

def Curve (x y : ℚ) : Prop := y^2=x^3-x^2-33920*x-45403034784
def Empty : Prop := ∀ x y : ℚ, ¬ Curve x y

theorem scaled {A B s : ℚ} (sp : s ≠ 0)
    (h : -A^3+48*(s^2)^2*A*1628176-64*(s^2)^3*78456463644800=27*B^2) :
    Curve (-A/(48*s^2)+1/3) (B/(64*s^3)) := by
  unfold Curve
  field_simp
  linarith only [h]

theorem point (u : a=s^2) (sp : s ≠ 0)
    (p : I a b c d e=1628176) (q : J a b c d e=78456463644800) :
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


theorem any_point (k : cubic x y=0) : ∃ X Y : ℚ, Curve X Y := by
  have h : Plane.pol x y 1=0 := by simpa [Plane.pol,cubic] using k
  have n : tangent x y ≠ 0 := by
    simpa only [tangent,Plane.tangent,den,num,Plane.b,Plane.a,one_pow,mul_one] using Plane.safe h
  by_cases w : den x y=0
  · have u : 11*x+1350*y ≠ 0 := by
      intro z
      apply n
      unfold tangent
      rw [w,z]
      ring
    have f : E x y=(11*x+1350*y)^2 := by
      unfold E
      unfold den at w
      linear_combination -1800*w
    apply point (b:=D x y) (c:=C x y) (d:=B x y) (e:=A x y) f u
    · rw [show I (E x y) (D x y) (C x y) (B x y) (A x y)=
          I (A x y) (B x y) (C x y) (D x y) (E x y) by unfold I;ring]
      exact I_eq x y
    rw [show J (E x y) (D x y) (C x y) (B x y) (A x y)=
          J (A x y) (B x y) (C x y) (D x y) (E x y) by unfold J;ring]
    exact J_eq k
  exact reach k w n

end A366724.Peak.Map
#print axioms A366724.Peak.Map.any_point
