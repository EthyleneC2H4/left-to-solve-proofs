import Mathlib.Tactic.IntervalCases
import BayScalar
import BayContent
import ArkValuation

/-! Restrictions on the 2-part of the common factor for the second cubic. -/
namespace A366724.Bay
open Elm

theorem Base.parity (P : Base) (d : 2 ∣ P.g) : P.v%8=1 := by
  have e := P.vunit d
  have z : ¬(2:ℤ) ∣ P.v := fun v ↦ e ((ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr (by simpa using v))
  obtain ⟨t,u⟩ := P.square
  have j : P.v%8=(t%8)^2%8 := by rw [u,pow_two,pow_two,Int.mul_emod]
  have w : t%8 < 8 := Int.emod_lt_of_pos _ (by decide)
  have v : 0 ≤ t%8 := Int.emod_nonneg _ (by decide)
  generalize t%8=x at j w v
  have k : x=0 ∨ x=1 ∨ x=2 ∨ x=3 ∨ x=4 ∨ x=5 ∨ x=6 ∨ x=7 := by omega
  rcases k with (rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl) <;> norm_num at j <;> omega

theorem Base.odd (P : Base) (d : ¬2 ∣ P.g) : P.u%2=1 := by
  by_contra v
  exact d (Int.dvd_gcd (by decide) (by omega))


theorem Base.even (P : Base) (d : 2 ∣ P.g) : P.u%4=2 := by
  have y := (Int.ofNat_dvd.mpr d).trans P.right
  have v := P.parity d
  by_contra f
  obtain ⟨k,h⟩ := (show (4:ℤ) ∣ P.u by omega)
  obtain ⟨l,g⟩ := (show (8:ℤ) ∣ P.v-1 by omega)
  have e : P.w^2%16=12 := by
    have q : (16:ℤ) ∣ P.w^2-12 := by
      rw [← P.eqn,F,h,show P.v=1+8*l by omega]
      let m := 1+8*l
      refine ⟨4*k^3-k^2*m-154814*k*m^2-63379901*m^3-1-6*l-48*l^2-128*l^3,?_⟩
      unfold m
      ring
    omega
  have t : P.w^2%16=(P.w%16)^2%16 := by rw [pow_two,pow_two,Int.mul_emod]
  have r : P.w%16 < 16 := Int.emod_lt_of_pos _ (by decide)
  have s : 0 ≤ P.w%16 := Int.emod_nonneg _ (by decide)
  generalize P.w%16=x at t r s
  interval_cases x <;> norm_num at t <;> omega

theorem Base.notEven (P : Base) (d : ¬2 ∣ P.g) : P.u%4=1 := by
  have u := P.odd d
  obtain ⟨z,k⟩ := P.square
  have b := congrArg (Int.castRingHom (ZMod 4)) P.eqn
  unfold F at b
  rw [k] at b
  simp only [map_sub,map_pow,map_mul,map_ofNat,Int.coe_castRingHom] at b
  have l : ∀ i j v : Fin 4,
      (i.val:ZMod 4)^3-i.val^2*(j.val:ZMod 4)^2-619256*i.val*((j.val:ZMod 4)^2)^2-
        1014078420*((j.val:ZMod 4)^2)^3=(v.val:ZMod 4)^2 → i.val%2=1 → i.val=1 := by
    decide +kernel
  have t := l ⟨_,(P.u:ZMod 4).val_lt⟩ ⟨_,(z:ZMod 4).val_lt⟩ ⟨_,(P.w:ZMod 4).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at t
  have j := ZMod.val_intCast (n:=4) P.u
  have m := t b (by omega)
  omega

theorem Base.high (P : Base) (d : 16 ∣ P.g) : (64:ℤ) ∣ P.u-26*P.v := by
  have u := P.parity (dvd_trans (by decide : 2 ∣ 16) d)
  obtain ⟨z,h⟩ := (Int.ofNat_dvd.mpr d).trans P.right
  obtain ⟨r,k⟩ := (Int.ofNat_dvd.mpr d).trans P.g_w
  norm_num at h k
  have b : 16*z^3-643*z^2*P.v-30090*z*P.v^2-3482046*P.v^3=r^2 := by
    apply mul_left_cancel₀ (by decide : (256:ℤ)≠0)
    have n := P.eqn
    rw [F,show P.u=16*z-214*P.v by omega,k] at n
    linear_combination n
  have e := congrArg (Int.castRingHom (ZMod 8)) b
  simp only [map_sub,map_mul,map_pow,map_ofNat,Int.coe_castRingHom] at e
  have a : (P.v:ZMod 8)=1 := by
    rw [← ZMod.intCast_mod P.v 8,show P.v%(↑(8:ℕ):ℤ)=1 by omega]
    norm_num
  rw [a,mul_one,one_pow,mul_one,one_pow,mul_one] at e
  have l : ∀ i j : Fin 8, 16*(i.val:ZMod 8)^3-643*i.val^2-30090*i.val-3482046=(j.val:ZMod 8)^2 →
      i.val%4=3 := by decide +kernel
  have t := l ⟨_,(z:ZMod 8).val_lt⟩ ⟨_,(r:ZMod 8).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at t
  have j := ZMod.val_intCast (n:=8) z
  have w := t e
  omega

theorem Base.low (P : Base) (d : 2 ∣ P.g) : 4 ∣ P.g := by
  have y := P.even d
  have x := P.parity d
  exact Int.dvd_gcd (by decide) (by omega)

end A366724.Bay
#print axioms A366724.Bay.Base.low
#print axioms A366724.Bay.Base.high
