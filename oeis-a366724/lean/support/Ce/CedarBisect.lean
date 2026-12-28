import CedarRingData
import Mathlib.Data.Rat.Lemmas

/- CedarModel -/
section
/-! Denominator normalization of the affine cubic. -/
namespace A366724.Cedar
open Elm
noncomputable section

def cubic {R : Type} [CommRing R] (x : R) := x^3-x^2-836102296*x+1784953119340

def Base.num (P : Base) := P.u
def Base.X (P : Base) : ℚ := (P.num:ℚ)/P.v

theorem homogeneous {u v : ℤ} (h : 0 < v) :
    cubic (((u:ℤ):ℚ)/v)*(v:ℚ)^3=(F u v:ℤ) := by
  have a : (v:ℚ) ≠ 0 := by exact_mod_cast h.ne'
  unfold cubic F
  push_cast
  field_simp

theorem Base.eq_X (P : Base) : cubic P.X*(P.v:ℚ)^3=(P.w:ℚ)^2 := by
  unfold X num
  rw [homogeneous P.vp,P.eqn,Int.cast_pow]

theorem prim (x : ℚ) : IsCoprime x.num (x.den:ℤ) := by
  rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast]
  exact x.reduced

theorem den_square {u v r s : ℤ} (vp : 0 < v) (c : IsCoprime u v)
    (t : IsCoprime r s) (eq : s^2*F u v = v^3*r^2) :
    F u v=r^2 ∧ ∃ z : ℤ, v=z^2 := by
  have a : IsCoprime v (F u v) := by
    apply IsCoprime.of_add_mul_right_right (z:=u^2+836102296*u*v-1784953119340*v^2)
    rw [show F u v + (u^2+836102296*u*v-1784953119340*v^2)*v=u^3 by unfold F;ring]
    exact c.symm.pow_right
  have u1 : v^3 ∣ s^2 := a.pow_left.dvd_of_dvd_mul_right ⟨_,eq⟩
  have u2 : s^2 ∣ v^3 := t.symm.pow_left.pow_right.dvd_of_dvd_mul_right ⟨_,eq.symm⟩
  have r1 := Int.dvd_antisymm (by positivity) (sq_nonneg _) u1 u2
  rw [← r1] at eq
  have z : v ∣ s := (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
    ((pow_dvd_pow _ (by decide : 2 ≤ 3)).trans u1)
  obtain ⟨k,rfl⟩ := z
  refine ⟨mul_left_cancel₀ (pow_ne_zero _ vp.ne') eq,k,?_⟩
  apply mul_left_cancel₀ (pow_ne_zero 2 vp.ne')
  linear_combination r1

theorem model {x y : ℚ} (t : y^2=cubic x) : ∃ P : Base, P.X=x ∧ P.u=x.num ∧ P.v=x.den := by
  let u := x.num
  let v : ℤ := x.den
  have h : 0 < v := by unfold v;exact_mod_cast x.den_pos
  have e : (u:ℚ)/v=x := x.num_div_den
  let r := y.num
  let s : ℤ := y.den
  have b : (r:ℚ)/(s:ℚ)=y := y.num_div_den
  have q : s^2*F u v=v^3*r^2 := by
    have i := homogeneous (u:=u) h
    rw [e,← t,← b] at i
    have sn : (s:ℚ) ≠ 0 := by unfold s;exact_mod_cast y.den_nz
    have j : (s:ℚ)^2*(F u v:ℤ)=(v:ℚ)^3*(r:ℚ)^2 := by rw [← i];field_simp
    exact_mod_cast j
  obtain ⟨f,k⟩ := den_square h (prim x) (prim y) q
  change F u v=r^2 at f
  have ne : r ≠ 0 := by
    intro z
    have g := vanishing (a:=alpha u v) (by rw [Nm_alpha,f,z];ring)
    have a := congrArg Elm.y g
    change -v=0 at a
    omega
  exact ⟨⟨u,v,|r|,h,abs_pos.mpr ne,prim x,k,by rw [f,sq_abs]⟩,e,rfl,rfl⟩

end
end A366724.Cedar
#print axioms A366724.Cedar.model
end

/- CedarHalf -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
abbrev rat := lift (Int.castRingHom ℚ)

theorem translated (P : Base) : rat P.A=emb (P.v:ℚ)*alpha P.X 1 := by
  have y : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  rw [Base.A,rat,lift_alpha,emul,Base.X,Base.num]
  simp [alpha,mul_div_cancel₀ _ y]

def Scalars := ∀ P : Base, P.u%2=1 → ∃ x : ℤ, ∃ b, P.A*emb x=b^2 ∧ b ≠ 0

theorem half_root (f : Scalars) (P : Base) (o : P.u%2=1) :
    ∃ z : Elm ℚ, z^2=alpha P.X 1 := by
  obtain ⟨x,b,u,t⟩ := f P o
  obtain ⟨n,hn,e⟩ := norm_square u t
  rw [Nm_emb] at e
  have z : (x:ℚ)^3=(n:ℚ)^2 := by rw [_root_.sq (n:ℚ)];exact_mod_cast e
  have w : x ≠ 0 := by intro h;rw [h,map_zero,mul_zero] at u;exact t (by
    apply vanishing
    apply eq_zero_of_pow_eq_zero (n:=2)
    rw [← Nm_square,← u];simp [Nm,zero_def])
  have xq : (x:ℚ) ≠ 0 := by exact_mod_cast w
  obtain ⟨k,v⟩ := P.square
  have y : (k:ℚ) ≠ 0 := by
    have t : k ≠ 0 := by intro z;rw [z] at v;have := P.vp;nlinarith
    exact_mod_cast t
  have vp : (P.v:ℚ)=(k:ℚ)^2 := by exact_mod_cast v
  have nn : (n:ℚ) ≠ 0 := by exact_mod_cast hn.ne'
  refine ⟨rat b*emb ((x:ℚ)/(n*k)),?_⟩
  rw [mul_pow,← map_pow,← u,map_mul,translated,← map_pow]
  have hb : rat (emb x)=emb (x:ℚ) := by simp [rat]
  rw [hb]
  have s : emb (P.v:ℚ)*emb (x:ℚ)*emb (((x:ℚ)/(n*k))^2)=1 := by
    rw [← map_mul,← map_mul,vp]
    have g : (k:ℚ)^2*x*((x:ℚ)/(n*k))^2=1 := by
      field_simp
      linear_combination z
    rw [g,map_one]
  linear_combination alpha P.X (1:ℚ)*s

def slope (x : ℚ) := 3*x^2-2*x-836102296
def dup (x y : ℚ) := 4*cubic y*(x+2*y-1)=slope y^2

theorem halve {x : ℚ} {z : Elm ℚ} (h : z^2=alpha x 1) :
    ∃ X Y : ℚ, Y^2=cubic X ∧ dup x X := by
  let s := tr z
  let t := tr (adj z)
  let r := Nm z
  have a : s^2-2*t=3*x-1 := by
    unfold s t
    rw [← tr_square,h,tr_alpha]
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


theorem split_odd (f : Scalars) {x y : ℚ} (p : y^2=cubic x) (o : x.num%2=1) :
    ∃ X Y : ℚ, Y^2=cubic X ∧ dup x X := by
  obtain ⟨P,e,w,_⟩ := model p
  obtain ⟨z,t⟩ := half_root f P (by rwa [w])
  rw [e] at t
  exact halve t

theorem nz {x y : ℚ} (p : y^2=cubic x) : y ≠ 0 := by
  obtain ⟨P,e,_,_⟩ := model p
  have m := P.eq_X
  rw [e,← p] at m
  have v : (P.w:ℚ) ≠ 0 := by exact_mod_cast P.wp.ne'
  intro z
  rw [z,zero_pow (by decide : 2≠0),zero_mul] at m
  exact (pow_ne_zero _ v) m.symm

end
end A366724.Cedar
#print axioms A366724.Cedar.half_root
#print axioms A366724.Cedar.halve
#print axioms A366724.Cedar.split_odd
#print axioms A366724.Cedar.nz
end
