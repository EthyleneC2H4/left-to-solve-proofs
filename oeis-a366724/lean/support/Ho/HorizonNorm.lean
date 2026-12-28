import HorizonData

/-! Quadratic norms at the top weight. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

abbrev U := Polynomial ℚ
abbrev V := Polynomial U

/-- A linear expression in a root of z²-Lz+K. -/
structure Pair (R : Type) where
  a : R
  b : R

namespace Pair
variable {R : Type} [CommRing R]
def atRoot (p : Pair R) (z : R) := p.a+p.b*z
def scale (p : Pair R) (c : R) : Pair R := ⟨c*p.a,c*p.b⟩
def sub (p s : Pair R) : Pair R := ⟨p.a-s.a,p.b-s.b⟩
def norm (p : Pair R) (L K : R) := p.a^2+L*p.a*p.b+K*p.b^2

theorem norm_factor (p : Pair R) {z L K : R} (f : z^2-L*z+K=0) :
    p.norm L K = p.atRoot z * p.atRoot (L-z) := by
  unfold norm atRoot
  linear_combination p.b^2*f

theorem norm_scale (p : Pair R) (c L K : R) :
    (p.scale c).norm L K=c^2*p.norm L K := by
  unfold norm scale
  ring

theorem norm_prod (p : Pair R) (d L K : R) :
    (-d*p.a-K*p.b)^2 + L*(-d*p.a-K*p.b)*(p.a+(L-d)*p.b)+K*(p.a+(L-d)*p.b)^2 =
      (d^2-L*d+K)*p.norm L K := by
  unfold norm
  ring
end Pair

def lin : U := 1568-30*X
def con : U := 19041*X^2+784*X^3

namespace Chords
variable (c : Chords) {i : ℕ}

theorem factor (h : 1 ≤ i) :
    (C (c.r i)*X)^2-lin*(C (c.r i)*X)+con =
    784*X*(X-C (c.x i))*(X-C (c.x (i+1))) := by
  have s := congrArg (C : ℚ →+* U) (c.plus i h)
  have p := congrArg (C : ℚ →+* U) (c.product i h)
  simp only [map_neg,map_ofNat,map_add,map_mul,map_pow] at s p
  unfold lin con
  linear_combination X^2*s-784*X*p

/-- Relation between two successive highest-weight terms. -/
structure Relation (j : ℕ) (p q : Pair U) : Prop where
  a : (X-C (c.x j))*q.a=C (c.q j)*(-(C (c.r j)*X)*p.a-con*p.b)
  b : (X-C (c.x j))*q.b=C (c.q j)*(p.a+(lin-C (c.r j)*X)*p.b)

variable {c} {p q : Pair U}

theorem Relation.norm (v : c.Relation i p q) (h : 1 ≤ i) :
    (X-C (c.x i))*q.norm lin con =
    C (c.q i)^2*784*X*(X-C (c.x (i+1)))*p.norm lin con := by
  apply mul_left_cancel₀ (X_sub_C_ne_zero (c.x i))
  rw [← mul_assoc,← sq,← Pair.norm_scale]
  have e : (q.scale (X-C (c.x i))).norm lin con =
      C (c.q i)^2 * ((C (c.r i)*X)^2-lin*(C (c.r i)*X)+con)*p.norm lin con := by
    rw [mul_assoc,← Pair.norm_prod]
    unfold Pair.norm Pair.scale
    rw [v.a,v.b]
    ring
  rw [e,c.factor h]
  ring

end Chords
end
end A366724.Horizon
#print axioms A366724.Horizon.Chords.Relation.norm
