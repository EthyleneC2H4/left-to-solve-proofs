import QuadPlane
import Mathlib.Algebra.Field.ZMod
namespace A366724.Planes
variable {R : Type} [CommRing R]

def times (m : R) (h : Fourth R) := promote (fun x ↦ m*x) h

theorem scale_root (m : R) (h : Fourth R) (z : R) :
    rootPoly (times m h) (m*z)=m^3*rootPoly h z := by
  simp only [rootPoly,times,promote]
  ring

theorem scale_along (D x y : R) :
    along D (D*x) (D*y) = times (D^4) (along 1 x y) := by
  simp only [along,gradient,hessian,quartic,times,promote]
  congr 1 <;> ring

theorem scale_mix (s m : R) (a b c : Fourth R) :
    together s (times m a) (times m b) (times m c)=times m (together s a b c) := by
  simp only [together,times,promote]
  congr 1 <;> ring

theorem scaling (s D a b c l x t y : R) :
    slice s D (D*a) (D*b) (D*c) l x t y=times (D^4) (slice s 1 a b c l x t y) := by
  unfold slice
  rw [show D*a*l+D*b*t=D*(a*l+b*t) by ring,
    show D*a*x+D*b*y+D*c=D*(a*x+b*y+c) by ring,
    scale_along,scale_along,scale_along,scale_mix]
  simp

variable {s D a b c : ℤ}

theorem Splits.monic (f : Splits s D a b c) (cp : (D:F) ≠ 0) (t y : ℕ) :
    ∃ z : F, rootPoly (slice (s:F) 1 (a/D:F) (b/D:F) (c/D:F) 1 0 t y) z=0 := by
  obtain ⟨z,w⟩ := f.test 1 0 t y
  have r := scaling (s:F) D (a/D) (b/D) (c/D) 1 0 t y
  rw [mul_div_cancel₀ _ cp,mul_div_cancel₀ _ cp,mul_div_cancel₀ _ cp] at r
  push_cast at w
  rw [r] at w
  have m : (D:F)^4 ≠ 0 := pow_ne_zero _ cp
  refine ⟨z/(D:F)^4,?_⟩
  apply (mul_eq_zero.mp (show ((D:F)^4)^3*rootPoly
      (slice (s:F) 1 (a/D) (b/D) (c/D) 1 0 t y) (z/(D:F)^4)=0 by
    rw [← scale_root,mul_div_cancel₀ _ m,w])).resolve_left (pow_ne_zero _ m)

end A366724.Planes
#print axioms A366724.Planes.Splits.monic
