import ValeProduct

namespace A366724.Vale.Chord
noncomputable section

def step (x y z t : ℚ) := ((y-t)/(x-z))^2-x-z+3

def pair (x z : ℚ) := (x*z+3453984)^2+4*526625028864*(x+z-3)
def trace (x z : ℚ) := (x+z)*(x*z-3453984)-6*x*z-2*526625028864
variable {x y z t : ℚ}

theorem expand (p : y^2=cubic x) (q : t^2=cubic z) (h : x ≠ z) :
    (x-z)^2*step x y z t=trace x z-2*y*t := by
  have n := sub_ne_zero.mpr h
  unfold step trace
  unfold cubic at p q
  field_simp
  linear_combination p+q

theorem double_sign (p : y^2=cubic x) (q : t^2=cubic z) (h : x ≠ z) :
    (x-z)^2*step x y z t*step x y z (-t)=pair x z ∧
    (x-z)^2*(step x y z t+step x y z (-t))=2*trace x z := by
  have v := expand p q h
  have w := expand p (show (-t)^2=cubic z by rwa [neg_sq]) h
  constructor
  · apply mul_left_cancel₀ (pow_ne_zero 2 (sub_ne_zero.mpr h))
    rw [v,mul_left_comm,w]
    rw [show (trace x z-2*y*t)*(trace x z-2*y*(-t))=trace x z^2-4*y^2*t^2 by ring,p,q]
    unfold trace pair cubic
    ring
  rw [mul_add,v,w]
  ring

theorem clear (P Q : Base) :
    (P.X-Q.X)^2*(P.v:ℚ)^2*Q.v^2=(bot P Q:ℤ) ∧
    pair P.X Q.X*(P.v:ℚ)^2*Q.v^2=(top P Q:ℤ) ∧
    2*trace P.X Q.X*(P.v:ℚ)^2*Q.v^2=(mid P Q:ℤ) := by
  have p : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have q : (Q.v:ℚ) ≠ 0 := by exact_mod_cast Q.vp.ne'
  unfold bot top mid pair trace Base.X
  push_cast
  refine ⟨?_,?_,?_⟩ <;> field_simp <;> ring

theorem bound {P Q U V : Base} (p : y^2=cubic P.X) (q : t^2=cubic Q.X) (h : P.X ≠ Q.X)
    (a : U.X=step P.X y Q.X t) (b : V.X=step P.X y Q.X (-t)) :
    U.num ≤ 3*P.num*Q.num ∨ V.num ≤ 3*P.num*Q.num := by
  obtain ⟨r,s⟩ := double_sign p q h
  rw [← a,← b] at r s
  obtain ⟨u,v,w⟩ := clear P Q
  have e : (bot P Q:ℚ)*U.X*V.X=top P Q := by
    rw [← u,← v]
    linear_combination (P.v:ℚ)^2*Q.v^2*r
  have f : (bot P Q:ℚ)*(U.X+V.X)=mid P Q := by
    rw [← u,← w]
    linear_combination (P.v:ℚ)^2*Q.v^2*s
  have l : U.X*U.v=U.num := div_mul_cancel₀ _ (by exact_mod_cast U.vp.ne')
  have m : V.X*V.v=V.num := div_mul_cancel₀ _ (by exact_mod_cast V.vp.ne')
  apply choose
  · apply (Int.cast_injective (α:=ℚ))
    push_cast
    rw [← l,← m,← e]
    ring
  apply (Int.cast_injective (α:=ℚ))
  push_cast
  rw [← l,← m,← f]
  ring

end
end A366724.Vale.Chord
#print axioms A366724.Vale.Chord.bound
