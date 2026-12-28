import BayHeight
import Mathlib.Data.Rat.Lemmas

/-! Denominator normalization of the affine cubic. -/
namespace A366724.Bay
open Elm
noncomputable section

def cubic {R : Type} [CommRing R] (x : R) := x^3+5*x^2-619248*x-1015316928

def Base.num (P : Base) := P.u-2*P.v
def Base.X (P : Base) : ℚ := (P.num:ℚ)/P.v

theorem Base.index (P : Base) : P.X+2=(P.u:ℚ)/P.v := by
  have h : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  unfold X num
  push_cast
  field_simp
  ring

theorem homogeneous {u v : ℤ} (h : 0 < v) :
    cubic (((u-2*v:ℤ):ℚ)/v)*(v:ℚ)^3=(F u v:ℤ) := by
  have a : (v:ℚ) ≠ 0 := by exact_mod_cast h.ne'
  unfold cubic F
  push_cast
  field_simp
  ring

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
    apply IsCoprime.of_add_mul_right_right (z:=u^2+619256*u*v+1014078420*v^2)
    rw [show F u v + (u^2+619256*u*v+1014078420*v^2)*v=u^3 by unfold F;ring]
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

def indexG (x : ℚ) := Int.gcd 48 ((x+2).num+214*(x+2).den)

theorem model {x y : ℚ} (t : y^2=cubic x) : ∃ P : Base, P.X=x ∧ P.g=indexG x := by
  let u := (x+2).num
  let v : ℤ := (x+2).den
  have h : 0 < v := by unfold v;exact_mod_cast (x+2).den_pos
  have e : ((u-2*v:ℤ):ℚ)/v=x := by
    have a := (x+2).num_div_den
    change (u:ℚ)/(v:ℚ)=x+2 at a
    have f : (v:ℚ) ≠ 0 := by exact_mod_cast h.ne'
    push_cast
    rw [sub_div,a,mul_div_cancel_right₀ _ f,add_sub_cancel_right]
  let r := y.num
  let s : ℤ := y.den
  have b : (r:ℚ)/(s:ℚ)=y := y.num_div_den
  have q : s^2*F u v=v^3*r^2 := by
    have i := homogeneous (u:=u) h
    rw [e,← t,← b] at i
    have sn : (s:ℚ) ≠ 0 := by unfold s;exact_mod_cast y.den_nz
    have j : (s:ℚ)^2*(F u v:ℤ)=(v:ℚ)^3*(r:ℚ)^2 := by rw [← i];field_simp
    exact_mod_cast j
  obtain ⟨f,k⟩ := den_square h (prim (x+2)) (prim y) q
  change F u v=r^2 at f
  have ne : r ≠ 0 := by
    intro z
    have g := vanishing (a:=alpha u v) (by rw [Nm_alpha,f,z];ring)
    have a := congrArg Elm.y g
    change -v=0 at a
    omega
  exact ⟨⟨u,v,|r|,h,abs_pos.mpr ne,prim (x+2),k,by rw [f,sq_abs]⟩,e,rfl⟩

end
end A366724.Bay
#print axioms A366724.Bay.model
