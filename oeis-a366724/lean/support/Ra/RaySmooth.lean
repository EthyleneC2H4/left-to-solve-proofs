import RayDiscriminant

namespace A366724.Pencil
variable {K : Type} [Field K] {t x u w : K}

theorem combine (a : dX t x u w=0) (b : A t*x-6*B t*u=0) :
    x^2*(A t^3+108*B t^2)=1044*B t^2*w^2 := by
  unfold dX at a
  linear_combination (36*B t^2)*a + A t*(A t*x+6*B t*u)*b

variable [CharZero K]

theorem axes (a : dX t x u w=0) (b : dU t x u=0)
    (c : dW x w=0) (f : B t ≠ 0) (g : A t^3+108*B t^2 ≠ 0)
    (h : 2304*A t^3+224443*B t^2 ≠ 0) : x=0 ∧ u=0 ∧ w=0 := by
  unfold dU at b
  unfold dW at c
  have w0 : w=0 := by
    by_contra wn
    have e := (mul_eq_zero.mp c).resolve_left (mul_ne_zero (by norm_num) wn)
    rcases eq_or_ne u 0 with r|r
    · unfold dX at a
      rw [r] at a
      have z : (224443:K)*w^2=0 := by
        linear_combination 841*a + 3*(288*w+29*x)*e
      exact (mul_ne_zero (by norm_num) (pow_ne_zero 2 wn)) z
    have l := combine a ((mul_eq_zero.mp b).resolve_left (mul_ne_zero (by norm_num) r))
    have s : 36*(2304*A t^3+224443*B t^2)*w^2=0 := by
      linear_combination 841*l+(A t^3+108*B t^2)*(288*w+29*x)*e
    exact (mul_ne_zero (mul_ne_zero (by norm_num) h) (pow_ne_zero 2 wn)) s
  have x0 : x=0 := by
    rcases eq_or_ne u 0 with r|r
    · unfold dX at a
      simp only [r,w0,OfNat.ofNat_ne_zero,ne_eq,not_false_eq_true,zero_pow,mul_zero,
        add_zero,sub_zero] at a
      exact eq_zero_of_pow_eq_zero ((mul_eq_zero.mp a).resolve_left (by norm_num))
    have l := combine a ((mul_eq_zero.mp b).resolve_left (mul_ne_zero (by norm_num) r))
    rw [w0,zero_pow (by decide : 2 ≠ 0),mul_zero] at l
    exact eq_zero_of_pow_eq_zero ((mul_eq_zero.mp l).resolve_right g)
  have u0 : u=0 := by
    by_contra r
    have j := (mul_eq_zero.mp b).resolve_left (mul_ne_zero (by norm_num) r)
    rw [x0,mul_zero,zero_sub,neg_eq_zero] at j
    exact (mul_ne_zero (mul_ne_zero (by norm_num) f) r) j
  exact ⟨x0,u0,w0⟩

theorem smooth {s : ℚ} (hs : 0 < s)
    (a : dX (s:K) x u w=0) (b : dU (s:K) x u=0) (c : dW x w=0) :
    x=0 ∧ u=0 ∧ w=0 := by
  have f : B s≠0 := by unfold B; positivity
  have g := (infinity hs).ne'
  have h := finite s
  apply axes a b c
  · unfold B at *
    exact_mod_cast f
  · unfold A B at *
    exact_mod_cast g
  · unfold A B at *
    exact_mod_cast h

end A366724.Pencil
#check @A366724.Pencil.smooth
#print axioms A366724.Pencil.combine
#print axioms A366724.Pencil.smooth
