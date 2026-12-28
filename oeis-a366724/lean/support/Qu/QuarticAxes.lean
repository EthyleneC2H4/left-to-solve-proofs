import QuadRational
namespace A366724.Planes
variable {a b c x y z : ℝ}

def containsLine (a b c x y z : ℝ) : Prop :=
  ∀ t : ℝ, quartic 1 (a*t+x)+quartic 1 (c*t+z)=2*quartic 1 (b*t+y)

theorem line_coeffs (h : containsLine a b c x y z) :
    a^4+c^4=2*b^4 ∧ a^3*x+c^3*z=2*b^3*y ∧
    6*((a*x)^2+(c*z)^2-2*(b*y)^2)=58*(a^2+c^2-2*b^2) ∧
    4*(a*x^3+c*z^3-2*b*y^3)-116*(a*x+c*z-2*b*y)+768*(a+c-2*b)=0 := by
  have u := h 0
  have v := h 1
  have w := h (-1)
  have p := h 2
  have q := h (-2)
  unfold quartic at u v w p q
  refine ⟨?_,?_,?_,?_⟩ <;> linarith only [u,v,w,p,q]

theorem direction (h : containsLine a b c x y z) (d : a ≠ 0 ∨ b ≠ 0 ∨ c ≠ 0) :
    b ≠ 0 := by
  intro bad
  have f := (line_coeffs h).1
  rw [bad] at f
  have p : a^4=0 := by nlinarith only [f,sq_nonneg (a^2),sq_nonneg (c^2)]
  have q : c^4=0 := by nlinarith only [f,sq_nonneg (a^2),sq_nonneg (c^2)]
  exact d.elim (fun t ↦ t (eq_zero_of_pow_eq_zero p))
    (fun t ↦ t.elim (fun k ↦ k bad) (fun k ↦ k (eq_zero_of_pow_eq_zero q)))

theorem slopes (h : containsLine a b c x y z) (d : b ≠ 0) :
    a^2=b^2 ∧ c^2=b^2 ∧ a*x=b*y ∧ c*z=b*y := by
  obtain ⟨f,u,v,_⟩ := line_coeffs h
  have pb : 0 < b^2 := sq_pos_of_ne_zero d
  have l : a^2+c^2 ≤ 2*b^2 := by
    by_contra! no
    nlinarith only [sq_nonneg (a^2-c^2),f,
      mul_pos (sub_pos.mpr no) (show 0 < a^2+c^2+2*b^2 by positivity)]
  have q : 0 ≤ (a*x)^2+(c*z)^2-2*(b*y)^2 := by
    have t := sq_nonneg (a^2*(c*z)-c^2*(a*x))
    apply nonneg_of_mul_nonneg_right _ (show 0 < 2*b^4 by positivity)
    have w := congrArg (fun m : ℝ ↦ m^2) u
    have p := congrArg (fun m : ℝ ↦ m*((a*x)^2+(c*z)^2)) f
    linarith only [t,w,p]
  have e : a^2+c^2=2*b^2 := by linarith only [q,v,l]
  have z1 := congrArg (fun m : ℝ ↦ m^2) e
  have g : (a^2-c^2)^2=0 := by linarith only [f,z1]
  have r : a^2=b^2 := by linarith only [eq_zero_of_pow_eq_zero g,e]
  have s : c^2=b^2 := by linarith only [r,e]
  have t : a*x+c*z=2*b*y := by
    apply mul_left_cancel₀ pb.ne'
    linarith only [u,congrArg (fun k ↦ k*(a*x)) r,congrArg (fun k ↦ k*(c*z)) s]
  have j : (a*x-c*z)^2=0 := by
    linarith only [congrArg (fun m : ℝ ↦ m^2) t,e,v]
  have k := eq_zero_of_pow_eq_zero j
  exact ⟨r,s,by linarith only [t,k],by linarith only [t,k]⟩

end A366724.Planes
#print axioms A366724.Planes.direction
#print axioms A366724.Planes.slopes
