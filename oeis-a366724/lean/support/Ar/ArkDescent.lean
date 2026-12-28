import ArkHalving

/-! Repeated halving is incompatible with the 2-adic valuations of the denominators. -/
namespace A366724.Ark
open Elm

variable {P Q : Base}

theorem Base.even_g (P : Base) (a : 2 ∣ P.num) : 2 ∣ P.g := by
  unfold num at a
  exact Int.dvd_gcd (by decide) (by omega)

theorem Base.even_num (P : Base) (a : 2 ∣ P.num) :
    16 ∣ P.num ∧ P.v%8=1 := by
  have u := P.even_g a
  have e := solve512 P u
  exact ⟨by unfold num;omega,P.parity u⟩

theorem G_odd {x y : ℤ} (h : ¬2 ∣ x) : ((G x y:ℤ):ZMod 2) ≠ 0 := by
  have t : (x:ZMod 2) ≠ 0 :=
    fun q ↦ h (by simpa using (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mp q)
  have u : (296576:ZMod 2)=0 := by decide
  have v : (5897729536:ZMod 2)=0 := by decide
  have w : (36733654784:ZMod 2)=0 := by decide
  unfold G
  push_cast
  rw [u,v,w,zero_mul,zero_mul,zero_mul,zero_mul,zero_mul,add_zero,add_zero,add_zero]
  exact pow_ne_zero _ t

theorem odd_step (h : Double P Q) (z : ¬2 ∣ Q.num) (k : ℕ) (d : (2:ℤ)^k ∣ Q.v) :
    (2:ℤ)^(k+1) ∣ P.v := by
  have g := (cop2 _ (G_odd (y:=Q.v) z)).symm
  apply g.pow_left.dvd_of_dvd_mul_left
  rw [← show 4*F Q.u Q.v*Q.v*P.num=G Q.num Q.v*P.v from h]
  obtain ⟨r,e⟩ := d
  exact ⟨2*F Q.u Q.v*r*P.num,by rw [e,pow_succ];ring⟩

theorem even_step (h : Double P Q) (z : 2 ∣ Q.num) : ¬2 ∣ P.num := by
  intro t
  obtain ⟨⟨r,k⟩,u⟩ := Q.even_num z
  have g : (512:ℤ) ∣ G Q.num Q.v := by
    have e := cop2 _ (P.vunit (P.even_g t))
    rw [show (512:ℤ)=2^9 by decide]
    apply e.symm.pow_left.dvd_of_dvd_mul_right
    have l : 64 ∣ F Q.u Q.v := by
      have a : Q.u=16*r+2*Q.v := by unfold Base.num at k;omega
      refine ⟨64*r^3+20*r^2*Q.v-37072*r*Q.v^2-11519003*Q.v^3,?_⟩
      rw [a,F]
      ring
    rw [← show 4*F Q.u Q.v*Q.v*P.num=G Q.num Q.v*P.v from h]
    obtain ⟨j,x⟩ := l
    obtain ⟨m,y⟩ := t
    exact ⟨j*Q.v*m,by rw [x,y];ring⟩
  have v : (2:ℤ) ∣ Q.v := by
    have a : G Q.num Q.v=256*Q.v^4+512*(128*r^4+148288*r^2*Q.v^2+184304048*r*Q.v^3+71745419*Q.v^4) := by
      rw [k,G];ring
    rw [a] at g
    have n : (512:ℤ) ∣ 256*Q.v^4 := (dvd_add_left (dvd_mul_right 512 _)).mp g
    have d : (2:ℤ) ∣ Q.v^4 :=
      strip_factor (show (256:ℤ) ≠ 0 by decide)
        (by rw [show (256:ℤ)*2=512 by decide];exact n)
    have e := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mpr
      (by simpa using d : ((2:ℕ):ℤ) ∣ Q.v^4)
    rw [Int.cast_pow] at e
    have f := (ZMod.intCast_zmod_eq_zero_iff_dvd Q.v 2).mp (eq_zero_of_pow_eq_zero e)
    simpa using f
  omega

theorem no_even (u : Exhausted) (P : Base) : ¬2 ∣ P.num := by
  obtain ⟨Q,h⟩ := previous u P
  by_cases z : 2 ∣ Q.num
  · exact even_step h z
  have v := odd_step h z 0 (by simp)
  norm_num at v
  intro t
  have a := (P.even_num t).2
  omega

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

end A366724.Ark
#print axioms A366724.Ark.denom_growth
#print axioms A366724.Ark.empty
