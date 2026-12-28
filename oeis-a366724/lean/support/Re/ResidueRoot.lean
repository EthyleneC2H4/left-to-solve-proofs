import ResidueDivide
import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.RingTheory.Coprime.Lemmas

/-! A simple linear factor of the norm gives a polynomial point. -/
namespace A366724.Horizon
open Polynomial
noncomputable section

variable {a b l k : U} {p : Pair V} {R : U} {J : V}

theorem den_clears (bn : b ≠ 0) (e : a^2+l*a*b+k*b^2=0) : b ∣ a := by
  let d := EuclideanDomain.gcd a b
  have g : d ∣ a := EuclideanDomain.gcd_dvd_left a b
  have h : d ∣ b := EuclideanDomain.gcd_dvd_right a b
  have dn : d ≠ 0 := ne_zero_of_dvd_ne_zero bn h
  obtain ⟨a',ha⟩ := g
  obtain ⟨b',hb⟩ := h
  let x := EuclideanDomain.gcdA a b
  let y := EuclideanDomain.gcdB a b
  have q : d=a*x+b*y := EuclideanDomain.gcd_eq_gcd_ab _ _
  refine ⟨a'*y-x*(l*a'+k*b'),?_⟩
  apply mul_left_cancel₀ dn
  linear_combination a*q+x*e+b*(y-l*x)*ha - b*k*x*hb

theorem den_point (bn : b ≠ 0) (e : a^2+l*a*b+k*b^2=0) :
    ∃ z : U, z^2-l*z+k=0 ∧ a+b*z=0 := by
  obtain ⟨z,rfl⟩ := den_clears bn e
  refine ⟨-z,?_,by ring⟩
  apply mul_left_cancel₀ (pow_ne_zero 2 bn)
  rw [mul_zero]
  linear_combination e

theorem simple_point (h : p.norm L K=(X-C R)*J) (u : J.eval R ≠ 0) :
    ∃ z : U, z^2-(L.eval R)*z+K.eval R=0 ∧ (p.a.eval R)+(p.b.eval R)*z=0 := by
  have n := congrArg (eval R) h
  simp only [Pair.norm,eval_add,eval_mul,eval_pow,eval_sub,eval_X,eval_C,sub_self,zero_mul] at n
  apply den_point _ n
  intro v
  rw [v,mul_zero,zero_pow (by decide : 2≠0),mul_zero,add_zero,add_zero] at n
  have y := eq_zero_of_pow_eq_zero n
  obtain ⟨f,ef⟩ := (dvd_iff_isRoot.mpr y : X-C R ∣ p.a)
  obtain ⟨g,eg⟩ := (dvd_iff_isRoot.mpr v : X-C R ∣ p.b)
  apply u
  apply dvd_iff_isRoot.mp
  refine ⟨f^2+L*f*g+K*g^2,?_⟩
  apply mul_left_cancel₀ (X_sub_C_ne_zero R)
  rw [← h,Pair.norm,ef,eg]
  ring

theorem root_coprime {a b R z : U} {u : ℚ} (v : u ≠ 0) (h : R ∣ a)
    (r : a-C u+b*z=0) : IsCoprime R z := by
  obtain ⟨k,rfl⟩ := h
  refine ⟨C (u⁻¹)*k,C (u⁻¹)*b,?_⟩
  have w : C (u⁻¹)*C u = (1:U) := by rw [← map_mul,inv_mul_cancel₀ v,map_one]
  linear_combination C (u⁻¹)*r + w

end
end A366724.Horizon
#print axioms A366724.Horizon.simple_point
#print axioms A366724.Horizon.root_coprime
