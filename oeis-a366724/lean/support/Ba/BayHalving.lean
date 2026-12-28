import BaySymbol

/-! Recover a rational half-point from the square in the cubic algebra. -/
namespace A366724.Bay
open Elm
noncomputable section

def slope (x : ℚ) := 3*x^2+10*x-619248
def dup (x y : ℚ) := 4*cubic y*(x+2*y+5)=slope y^2

theorem halve {x : ℚ} {z : Elm ℚ} (h : z^2=alpha (x+2) 1) :
    ∃ X Y : ℚ, Y^2=cubic X ∧ dup x X := by
  let s := tr z
  let t := tr (adj z)
  let r := Nm z
  have a : s^2-2*t=3*x+5 := by
    unfold s t
    rw [← tr_square,h,tr_alpha]
    ring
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

def G {R : Type} [CommRing R] (u v : R) :=
  u^4-8*u^3*v+1238520*u^2*v^2+8117581408*u*v^3+387534307216*v^4

theorem dup_val {x y : ℚ} (h : dup x y) : 4*cubic y*x=G (y+2) 1 := by
  unfold dup slope cubic at h
  unfold G cubic
  linear_combination h

def Double (P Q : Base) :=
  4*F Q.u Q.v*Q.v*P.num=G Q.u Q.v*P.v

theorem clear_dup {P Q : Base} (h : dup P.X Q.X) : Double P Q := by
  have a := dup_val h
  have j : G (Q.X+2) 1*(Q.v:ℚ)^4=(G Q.u Q.v:ℤ) := by
    have v : (Q.v:ℚ) ≠ 0 := by exact_mod_cast Q.vp.ne'
    rw [Q.index]
    unfold G
    push_cast
    field_simp
  have t : 4*(F Q.u Q.v:ℤ)*(Q.v:ℚ)*P.X=(G Q.u Q.v:ℤ) := by
    rw [← j,← a,Q.eqn,Int.cast_pow,← Q.eq_X]
    ring
  have v : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  rw [Base.X,← mul_div_assoc,div_eq_iff v] at t
  unfold Double
  exact_mod_cast t

theorem converted {P : Base} {i : ℕ} (u : Kind P.g i) (a : Kummer P.X i) : Matches P i := by
  obtain ⟨t,g⟩ := a
  obtain ⟨r,w⟩ := P.square
  refine ⟨u,emb (r:ℚ)*t,?_⟩
  rw [map_mul,translated,w,Int.cast_pow,map_pow,mul_pow,← g,mul_assoc]

theorem half {P : Base} (h : Kummer P.X 0) : ∃ Q : Base, Double P Q := by
  obtain ⟨z,g⟩ := h
  rw [show delta 0=1 from rfl,map_one,mul_one] at g
  obtain ⟨x,y,v,j⟩ := halve g.symm
  obtain ⟨Q,q,_⟩ := model v
  exact ⟨Q,clear_dup (by rwa [q])⟩

end
end A366724.Bay
#print axioms A366724.Bay.converted
#print axioms A366724.Bay.half
