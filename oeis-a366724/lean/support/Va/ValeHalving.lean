import ValeModel

/-! Recover a rational half-point from the square in the cubic algebra. -/
namespace A366724.Vale
open Elm
noncomputable section

def slope (x : ℚ) := 3*x^2-6*x-3453984
def dup (x y : ℚ) := 4*cubic y*(x+2*y-3)=slope y^2

theorem halve {x : ℚ} {z : Elm ℚ} (h : z^2=alpha (x) 1) :
    ∃ X Y : ℚ, Y^2=cubic X ∧ dup x X := by
  let s := tr z
  let t := tr (adj z)
  let r := Nm z
  have a : s^2-2*t=3*x-3 := by
    unfold s t
    rw [← tr_square,h,tr_alpha,mul_one]
  have b : t^2-2*s*r=slope x := by
    unfold s t r slope
    rw [← tr2_square,h,tr2_alpha]
    ring
  have c : r^2=cubic x := by
    unfold r cubic
    rw [← Nm_square,h,Nm_alpha,F]
    ring
  have d : (s*t-r)^2=cubic (x+t) := by
    unfold slope at b
    unfold cubic at c ⊢
    linear_combination t^2*a+t*b+c
  have y : slope (x+t)=2*s*(s*t-r) := by
    unfold slope at b ⊢
    linear_combination -2*t*a - b
  refine ⟨x+t,s*t-r,d,?_⟩
  rw [dup,← d,y]
  linear_combination -4*(s*t-r)^2*a

def G {R : Type} [CommRing R] (x v : R) :=
  x^4+6907968*x^2*v^2+4213000230912*x*v^3+5610505125888*v^4

theorem dup_val {x y : ℚ} (h : dup x y) : 4*cubic y*x=G y 1 := by
  unfold dup slope cubic at h
  unfold G cubic
  linear_combination h

def Double (P Q : Base) :=
  4*F Q.u Q.v*Q.v*P.num=G Q.num Q.v*P.v

theorem clear_dup {P Q : Base} (h : dup P.X Q.X) : Double P Q := by
  have a := dup_val h
  have j : G Q.X 1*(Q.v:ℚ)^4=(G Q.num Q.v:ℤ) := by
    have v : (Q.v:ℚ) ≠ 0 := by exact_mod_cast Q.vp.ne'
    unfold Base.X G
    push_cast
    field_simp
  have t : 4*(F Q.u Q.v:ℤ)*(Q.v:ℚ)*P.X=(G Q.num Q.v:ℤ) := by
    rw [← j,← a,Q.eqn,Int.cast_pow,← Q.eq_X]
    ring
  have v : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  rw [Base.X,← mul_div_assoc,div_eq_iff v] at t
  unfold Double
  exact_mod_cast t

end
end A366724.Vale
#print axioms A366724.Vale.clear_dup
#print axioms A366724.Vale.halve
