import RayMap
import SecantRatios
namespace A366724.Ray
open A366724.Contact
variable {a m d p q : ℕ}

theorem image (e : Hit a m d) (r : d=2*m) : ∃ x y : ℚ, Curve x y := by
  let z : ℤ := 2*(a:ℤ)+1+m
  have mp : 0 < m := e.hl
  have f : cubic z m=0 := by
    have h := e.eq
    rw [r,show m+2*m=3*m by omega] at h
    have t := face3 a m
    rw [h,sub_self] at t
    apply (mul_eq_zero.mp t.symm).resolve_left (by have := Int.natCast_ne_zero.mpr mp.ne';omega)
  apply reach (x:=(z:ℚ)) (y:=((m:ℤ):ℚ))
  · unfold cubic at f ⊢
    exact_mod_cast f
  · unfold den z
    push_cast
    positivity
  exact no_flex f

theorem no_three (e : Hit a m d) (f : Empty) : d ≠ 2*m := by
  intro l
  obtain ⟨x,y,w⟩ := image e l
  exact f x y w

theorem alternative (hp : p.Prime) (hq : q.Prime) (e : Hit a m d)
    (z : Secant.total a m d ∣ p^2*q) :
    ((d=m ∧ other (2*a+1-(m:ℤ)) m=0) ∨
     (d=2*m ∧ ∃ x y : ℚ, Curve x y)) ∧ (m=p ∨ m=2*p) ∧ q > 6250 := by
  obtain ⟨u,f,t⟩ := Secant.two_scales hp hq e z
  refine ⟨?_,f,t⟩
  rcases u with r|r
  · have h := e.eq
    rw [r,show m+m=2*m by omega] at h
    have k := face2 a m
    rw [h,sub_self,mul_zero] at k
    have mp := e.hl
    exact .inl ⟨r,(mul_eq_zero.mp k.symm).resolve_left (by omega)⟩
  exact .inr ⟨r,image e r⟩

end A366724.Ray
#check @A366724.Ray.alternative
#print axioms A366724.Ray.no_three
#print axioms A366724.Ray.alternative
