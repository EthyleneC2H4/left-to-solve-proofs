import ArkProject
namespace A366724.Ark.Plane

variable {t : Bool} {p : ℕ}

theorem clear_den (x y : ℚ) :
    ∃ a b d : ℤ, 0 < d ∧ (a:ℚ)=d*x ∧ (b:ℚ)=d*y := by
  refine ⟨x.num*y.den,y.num*x.den,(x.den:ℤ)*y.den,by have := x.den_pos;have := y.den_pos;positivity,?_,?_⟩
  · push_cast
    have e := (div_eq_iff (show (x.den:ℚ) ≠ 0 by exact_mod_cast x.den_nz)).mp x.num_div_den
    rw [e]
    ring
  push_cast
  have e := (div_eq_iff (show (y.den:ℚ) ≠ 0 by exact_mod_cast y.den_nz)).mp y.num_div_den
  rw [e]
  ring

theorem rational_nonzero (e : scan t p) (w : 1 < p)
    {x y : ℚ} (h : pol x y 1=0) : side t x y 1 ≠ 0 := by
  intro z
  obtain ⟨i,j,d,k,r,s⟩ := clear_den x y
  have q : pol (i:ℚ) j d=0 := by
    rw [r,s]
    simpa only [mul_one,h,mul_zero] using pol_scale x y 1 (d:ℚ)
  have v : side t (i:ℚ) j d=0 := by
    rw [r,s]
    simpa only [mul_one,z,mul_zero] using side_scale t x y 1 (d:ℚ)
  apply no_int (x:=i) (y:=j) e w _ _ k
  · cases t <;> simp only [side,Bool.false_eq_true,if_true,if_false,tangent,a,b] at v ⊢ <;>
      exact_mod_cast v
  unfold pol at q ⊢
  exact_mod_cast q

theorem safe {x y : ℚ} (h : pol x y 1=0) : b x y ≠ 0 ∧ tangent x y 1 ≠ 0 :=
  ⟨rational_nonzero clear31 (by decide) h,rational_nonzero clear7 (by decide) h⟩

end A366724.Ark.Plane
#print axioms A366724.Ark.Plane.safe
