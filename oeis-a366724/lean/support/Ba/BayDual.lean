import BayDoubleLink

namespace A366724.Bay
open Elm

def D1 (x m : ℤ) := 71*x+394*m-433
def N1 (x m : ℤ) := 2*(69184*x+111346*m-116989)
def Q1 (x m : ℤ) := 2*(4626697776*m^2+1017571291*m*x+3178728*x^2+561234970*x-5604371544)
def J (x m : ℤ) := 3*x^2+26*x*m+61*m^2-29

variable {x m : ℤ}
theorem lines (x m : ℤ) :
    Q1 x m^2-D1 x m*F (N1 x m) (D1 x m) =
    -4*(198183817252519824*m+32878948082309611*x-218111362579193280)*plane x m := by
  unfold N1 D1 Q1 F plane
  ring

theorem back (h : plane x m=0) (v : D1 x m ≠ 0) :
    ∃ P : Base, D1 x m*P.u=N1 x m*P.v := by
  have d : (D1 x m:ℚ) ≠ 0 := by exact_mod_cast v
  have y := congrArg (Int.castRingHom ℚ) (lines x m)
  rw [h,mul_zero] at y
  simp only [F,map_pow,map_mul,map_sub,map_ofNat,map_zero,Int.coe_castRingHom] at y
  have g : ((Q1 x m:ℚ)/(D1 x m:ℚ)^2)^2=cubic ((N1 x m:ℚ)/(D1 x m:ℚ)-2) := by
    unfold cubic
    field_simp
    linear_combination y
  obtain ⟨P,r,_⟩ := model g
  have e := P.index
  rw [r,sub_add_cancel] at e
  have w : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have z : N1 x m*P.v=P.u*D1 x m := by exact_mod_cast (div_eq_div_iff d w).mp e
  exact ⟨P,(mul_comm _ _).trans z.symm⟩

def unique (p : ℕ) := ∀ a : Fin p,
    (a.val:ZMod p)^3-47*(a.val:ZMod p)*(2:ZMod p)^2-144*(2:ZMod p)^3-29*a.val+192=0 →
    71*(a.val:ZMod p)+394*2-433=0 ∧
      2*(69184*(a.val:ZMod p)+111346*2-116989) ≠ 0

instance (p : ℕ) : Decidable (unique p) := by unfold unique;infer_instance

theorem smallUnique : unique 53 := by decide +kernel
set_option maxRecDepth 6000 in
theorem largeUnique : unique 487 := by decide +kernel

theorem sharedPrime {P : Base} {p : ℕ} [Fact p.Prime]
    (g : plane x m=0) (h : D1 x m*P.u=N1 x m*P.v)
    (e : (p:ℤ) ∣ m-2) (u : unique p) : (p:ℤ) ∣ P.v := by
  have a := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr e
  rw [Int.cast_sub,Int.cast_ofNat,sub_eq_zero] at a
  have b := congrArg (Int.castRingHom (ZMod p)) g
  simp only [plane,map_add,map_pow,map_mul,map_sub,map_ofNat,map_zero,Int.coe_castRingHom,a] at b
  have t := u ⟨_,(x:ZMod p).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at t
  obtain ⟨r,z⟩ := t b
  have c := congrArg (Int.castRingHom (ZMod p)) h
  simp only [D1,N1,map_add,map_sub,map_mul,map_ofNat,Int.coe_castRingHom,a,r,zero_mul] at c
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp ((mul_eq_zero.mp c.symm).resolve_left z)

theorem dual (b : Reviewed) (e : plane x m=0) (p : 53 ∣ m-2) (q : 487 ∣ m-2) : 3 ∣ D1 x m := by
  by_cases d : D1 x m=0
  · rw [d];exact dvd_zero _
  obtain ⟨P,k⟩ := back e d
  have h53 : Fact (Nat.Prime 53) := ⟨by norm_num⟩
  have h487 : Fact (Nat.Prime 487) := ⟨by norm_num⟩
  have t := dual_link b (sharedPrime e k p smallUnique) (sharedPrime e k q largeUnique)
  have a := P.nonvanish (p:=3) ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 3).mpr t)
  apply A366724.Ark.unit_dvd (p:=3) a
  rw [mul_comm,k]
  exact dvd_mul_of_dvd_right t _

theorem gap_three (b : Reviewed) (e : plane x m=0)
    (p : 53 ∣ m-2) (q : 487 ∣ m-2) (r : 3 ∣ m-2) : 3 ∣ J x m := by
  have d := dual b e p q
  have t : (3:ℤ) ∣ x-1 := by
    rw [show x-1=m-2-D1 x m+3*(24*x+131*m-144) by unfold D1;ring]
    exact dvd_add (dvd_sub r d) (dvd_mul_right _ _)
  obtain ⟨i,j⟩ := t
  obtain ⟨k,l⟩ := r
  rw [show x=1+3*i by linarith only [j],show m=2+3*k by linarith only [l],J]
  refine ⟨9*i^2+78*i*k+183*k^2+58*i+270*k+90,?_⟩
  ring

end A366724.Bay
#print axioms A366724.Bay.gap_three
