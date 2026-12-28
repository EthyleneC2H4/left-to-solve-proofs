import PeakHalving
namespace A366724.Peak
open Elm
variable {P Q : Base} {x v : ℤ}

theorem G_split (x v : ℤ) :
    G x v=x^4+128*v^4+256*(265*x^2*v^2+1418844837*x*v^3-704928019*v^4) := by
  unfold G;ring

theorem G_odd {x y : ℤ} (h : ¬2 ∣ x) : ((G x y:ℤ):ZMod 2) ≠ 0 := by
  have t : (x:ZMod 2) ≠ 0 :=
    fun q ↦ h (by simpa using (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mp q)
  rw [G_split]
  push_cast
  rw [show (128:ZMod 2)=0 by decide,show (256:ZMod 2)=0 by decide,zero_mul,zero_mul,add_zero,add_zero]
  exact pow_ne_zero _ t

theorem cop2 (a : ℤ) (h : (a:ZMod 2) ≠ 0) : IsCoprime a 2 := by
  have e : ¬(2:ℤ) ∣ a := fun u ↦ h ((ZMod.intCast_zmod_eq_zero_iff_dvd a 2).mpr (by simpa using u))
  exact ⟨1,-(a/2),by omega⟩

theorem odd_step (h : Double P Q) (z : ¬2 ∣ Q.num) (k : ℕ) (d : (2:ℤ)^k ∣ Q.v) :
    (2:ℤ)^(k+1) ∣ P.v := by
  have g := (cop2 _ (G_odd (y:=Q.v) z)).symm
  apply g.pow_left.dvd_of_dvd_mul_left
  rw [← show 4*F Q.u Q.v*Q.v*P.num=G Q.num Q.v*P.v from h]
  obtain ⟨r,e⟩ := d
  exact ⟨2*F Q.u Q.v*r*P.num,by rw [e,pow_succ];ring⟩

theorem v_odd (h : 2 ∣ P.num) : (P.v:ZMod 2) ≠ 0 := by
  intro z
  apply P.nonvanish z
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr
  exact h

theorem norm_mod (x v : ℤ) :
    F x v=x^2*(x-v)+16*(-2120*x*v^2-2837689674*v^3) := by unfold F;ring

theorem two_to_four (h : Double P Q) (l : 2 ∣ P.num) : 4 ∣ Q.num := by
  have z : 2 ∣ Q.num := by
    by_contra n
    have w := odd_step h n 0 (by simp)
    apply v_odd l
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (by simpa using w)
  have f : 4 ∣ F Q.u Q.v := by
    rw [norm_mod]
    exact dvd_add (dvd_mul_of_dvd_left (show (2:ℤ)^2 ∣ Q.u^2 from pow_dvd_pow_of_dvd z _) _)
      (dvd_mul_of_dvd_left (by decide) _)
  have a : 32 ∣ G Q.num Q.v := by
    have c : IsCoprime (32:ℤ) P.v := (cop2 _ (v_odd l)).symm.pow_left (m:=5)
    apply c.dvd_of_dvd_mul_right
    rw [← show 4*F Q.u Q.v*Q.v*P.num=G Q.num Q.v*P.v from h]
    exact mul_dvd_mul (dvd_mul_of_dvd_left (mul_dvd_mul (dvd_refl (4:ℤ)) f) _) l
  rw [G_split] at a
  have b : 32 ∣ Q.num^4 :=
    (dvd_add_left (dvd_mul_of_dvd_left (by decide : (32:ℤ) ∣ 128) _)).mp
      ((dvd_add_left (dvd_mul_of_dvd_left (by decide : (32:ℤ) ∣ 256) _)).mp a)
  obtain ⟨u,k⟩ := z
  rw [k,mul_pow] at b
  have d : (2:ℤ) ∣ u^4 := (mul_dvd_mul_iff_left (by decide : (2:ℤ)^4 ≠ 0)).mp b
  have e : (u:ZMod 2)^4=0 := by
    rw [← Int.cast_pow]
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (by simpa using d)
  have y := (ZMod.intCast_zmod_eq_zero_iff_dvd u 2).mp (eq_zero_of_pow_eq_zero e)
  rw [k]
  exact mul_dvd_mul (dvd_refl (2:ℤ)) (show (2:ℤ) ∣ u from y)

theorem no_four_step (h : Double P Q) : ¬4 ∣ P.num := by
  intro p
  have p2 : 2 ∣ P.num := (by decide : (2:ℤ) ∣ 4).trans p
  have q := two_to_four h p2
  have f : 16 ∣ F Q.u Q.v := by
    rw [norm_mod]
    exact dvd_add (dvd_mul_of_dvd_left (show (4:ℤ)^2 ∣ Q.u^2 from pow_dvd_pow_of_dvd q _) _)
      (dvd_mul_right _ _)
  have a : 256 ∣ G Q.num Q.v := by
    have c : IsCoprime (256:ℤ) P.v := (cop2 _ (v_odd p2)).symm.pow_left (m:=8)
    apply c.dvd_of_dvd_mul_right
    rw [← show 4*F Q.u Q.v*Q.v*P.num=G Q.num Q.v*P.v from h]
    exact mul_dvd_mul (dvd_mul_of_dvd_left (mul_dvd_mul (dvd_refl (4:ℤ)) f) _) p
  rw [G_split] at a
  have t : 256 ∣ Q.num^4 := pow_dvd_pow_of_dvd q 4
  have a₁ : 256 ∣ Q.num^4+128*Q.v^4 := (dvd_add_left (dvd_mul_right _ _)).mp a
  have k : (128:ℤ)*2 ∣ 128*Q.v^4 := (dvd_add_right t).mp a₁
  have b : 2 ∣ Q.v^4 := (mul_dvd_mul_iff_left (by decide : (128:ℤ) ≠ 0)).mp k
  have y : (Q.v:ZMod 2)^4=0 := by
    rw [← Int.cast_pow]
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (by simpa using b)
  exact v_odd (P:=Q) ((by decide : (2:ℤ) ∣ 4).trans q) (eq_zero_of_pow_eq_zero y)

theorem no_even (u : Exhausted) (P : Base) : ¬2 ∣ P.num := by
  obtain ⟨Q,h⟩ := previous u P
  obtain ⟨R,g⟩ := previous u Q
  exact fun t ↦ no_four_step g (two_to_four h t)

theorem denom_growth (u : Exhausted) (P : Base) (n : ℕ) : (2:ℤ)^n ∣ P.v := by
  induction n generalizing P with
  | zero => simp
  | succ n ih =>
    obtain ⟨Q,h⟩ := previous u P
    exact odd_step h (no_even u Q) n (ih Q)

theorem impossible (h : Exhausted) (P : Base) : False := by
  have k := Int.le_of_dvd P.vp (denom_growth h P P.v.natAbs)
  have v : (P.v.natAbs:ℤ)<(2:ℤ)^P.v.natAbs := by
    exact_mod_cast Nat.lt_two_pow_self
  rw [Int.natCast_natAbs,abs_of_pos P.vp] at v
  exact k.not_gt v

theorem empty (h : Exhausted) (x y : ℚ) : y^2 ≠ cubic x := by
  intro v
  obtain ⟨P,_⟩ := model v
  exact impossible h P

end A366724.Peak
#print axioms A366724.Peak.denom_growth
#print axioms A366724.Peak.empty

