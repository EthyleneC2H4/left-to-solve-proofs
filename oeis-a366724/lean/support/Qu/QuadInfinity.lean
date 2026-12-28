import QuadProject

namespace A366724.Planes
variable {R : Type} [CommRing R]

def horizon (D l w : R) : Fourth R :=
  ⟨-D^4+58*D^2*l^2-768*D*l^3,
  -16*D^4+58*D^2*(8*l^2+2*l*w)-768*D*(3*l^3+3*l^2*w),
  -48*D^4+58*D^2*(7*l^2+16*l*w+w^2)-768*D*(9*l^2*w+3*l*w^2),
  -64*D^4+58*D^2*(14*l*w+8*w^2)-768*D*(9*l*w^2+w^3),
  -31*D^4+58*D^2*(7*w^2)-768*D*(3*w^3)⟩

theorem transfer (D l w : ℤ) :
    promote (fun x : ℤ ↦ (x:R)) (horizon D l w) = horizon (D:R) l w := by
  simp only [promote,horizon]
  push_cast
  rfl

theorem infinity (D l w x : ℚ) :
    value (horizon D l w) x=quartic (l*x+w) (D*x) -
      2*quartic (l*x+w) (D*(x+2)) + quartic (l*x+w) D := by
  simp only [value,horizon,quartic]
  ring

theorem no_root : ∀ z : Fin 13, rootPoly (horizon 1 0 0) (z.val:F) ≠ 0 :=
  by decide +kernel

theorem never {D : F} (hd : D ≠ 0) (z : F) :
    rootPoly (horizon D 0 0) z ≠ 0 := by
  have e : horizon D 0 0=times (D^4) (horizon 1 0 0) := by
    simp only [horizon,times,promote]
    congr 1 <;> ring
  have d := pow_ne_zero 4 hd
  have f := scale_root (D^4) (horizon (1:F) 0 0) (z/D^4)
  rw [mul_div_cancel₀ _ d,← e] at f
  have x := no_root (idx (z/D^4))
  rw [idx_eq] at x
  rw [f]
  exact mul_ne_zero (pow_ne_zero _ d) x

variable {A B C D : ℤ}

theorem algebra (h : Factors 1 A B C D) :
    ∃ p q : Tri, Over (horizon D (A+B) (2*B+C)) p q := by
  obtain ⟨p,q,eq⟩ := h
  let s (p : Form) := (p.flipT.substitute D A B C).cut 1 0 1 2
  refine ⟨s p,s q,?_⟩
  unfold Over
  rw [transfer]
  apply identify
  intro u
  rw [infinity,quart]
  unfold s
  rw [← Quad.on_line,← Quad.on_line,Form.specialize,Form.specialize,p.revT,q.revT]
  simp only [one_mul,add_zero]
  push_cast
  rw [show ((A:ℚ)+B)*u+(2*B+C)=(A:ℚ)*u+B*(u+2)+C by ring]
  have y := eq (D*u) (D*(u+2)) D (A*u+B*(u+2)+C) (by ring)
  push_cast at y
  linarith only [y]

theorem Factors.finite (h : Factors 1 A B C D)
    (a : (A:F)=0) (b : (B:F)=0) (c : (C:F)=0) : (D:F)=0 := by
  by_contra hD
  obtain ⟨p,q,r⟩ := algebra h
  obtain ⟨z,e⟩ := r.mod_root
  rw [transfer] at e
  push_cast at e
  simp only [a,b,c,mul_zero,zero_add] at e
  exact never hD z e

end A366724.Planes
#print axioms A366724.Planes.Factors.finite
