import MeasureGCD

namespace A366724.Bay
open Elm

variable (P Q : Base)

theorem Base.cop_num : IsCoprime P.num P.v := by
  apply IsCoprime.of_add_mul_right_left (z:=2)
  rw [num,sub_add_cancel]
  exact P.cop

theorem Base.cop_G : IsCoprime (G P.u P.v) P.v := by
  apply IsCoprime.of_add_mul_right_left (z:=8*P.u^3-1238520*P.u^2*P.v-
    8117581408*P.u*P.v^2-387534307216*P.v^3)
  convert P.cop.pow_left (m:=4) using 1
  unfold G
  ring

theorem Base.height : 1206*P.v < P.num := by
  have k : 0 < (P.num-1206*P.v)*(P.num^2+1211*P.num*P.v+841218*P.v^2) := by
    rw [show (P.num-1206*P.v)*(P.num^2+1211*P.num*P.v+841218*P.v^2)=
      F P.u P.v+808020*P.v^3 by unfold num F;ring,P.eqn]
    have u := P.vp
    positivity
  have a : 0 ≤ P.num^2+1211*P.num*P.v+841218*P.v^2 := by
    linarith only [sq_nonneg (2*P.num+1211*P.v),sq_nonneg P.v]
  exact sub_pos.mp (pos_of_mul_pos_left k a)

theorem Base.npos : 0 < P.num := by have := P.vp;have := P.height;omega

def overlap := Int.gcd (2*P.w) (der P.u P.v)

theorem common_bound : overlap P ∣ 192 := by
  let g : ℤ := overlap P
  have v : g^2 ∣ 4*F P.u P.v := by
    rw [P.eqn,show 4*P.w^2=(2*P.w)^2 by ring]
    exact pow_dvd_pow_of_dvd (Int.gcd_dvd_left _ _) 2
  have u : g^2 ∣ der P.u P.v^2 := pow_dvd_pow_of_dvd (Int.gcd_dvd_right _ _) 2
  have a : g^2 ∣ G P.u P.v := by
    rw [derivative_eq] at u
    exact (dvd_add_left (dvd_mul_of_dvd_left v _)).mp u
  have k : g^2 ∣ 107308020373234421760*P.v^6 := by
    obtain ⟨r,hr⟩ := v
    obtain ⟨s,hs⟩ := u
    refine ⟨4*(4*der P.u P.v-(3*P.u-P.v)^2)*s+
      (4*(3*P.u-P.v)^3+27*F P.u P.v-18*(3*P.u-P.v)*der P.u P.v)*r,?_⟩
    linear_combination 4*discriminant P.u P.v + 4*(4*der P.u P.v-(3*P.u-P.v)^2)*hs+
      (4*(3*P.u-P.v)^3+27*F P.u P.v-18*(3*P.u-P.v)*der P.u P.v)*hr
  have b := (P.cop_G.of_isCoprime_of_dvd_left a).pow_right.dvd_of_dvd_mul_right k
  apply small_disc
  unfold g at b
  exact_mod_cast b

theorem common_factor {l : ℤ} (v : l ∣ 4*F P.u P.v*P.v) (u : l ∣ G P.u P.v) : l ∣ 36864 := by
  have a := (P.cop_G.of_isCoprime_of_dvd_left u).dvd_of_dvd_mul_right v
  have y : l ∣ der P.u P.v^2 := by rw [derivative_eq];exact dvd_add u (dvd_mul_of_dvd_left a _)
  rw [P.eqn,show 4*P.w^2=(2*P.w)^2 by ring] at a
  have d : ((overlap P:ℤ)) ∣ 192 := by exact_mod_cast common_bound P
  exact (gcd_cover a y).trans (pow_dvd_pow_of_dvd d 2)

variable {P Q}
theorem shrinks (h : Double P Q) : Q.num^4 ≤ 36864*P.num := by
  unfold Double at h
  let d := 4*F Q.u Q.v*Q.v
  have hp := P.vp
  have wp := Q.wp
  have vp := Q.vp
  have b : P.v ∣ d := P.cop_num.symm.dvd_of_dvd_mul_right ⟨_,h.trans (mul_comm _ _)⟩
  obtain ⟨k,x⟩ := b
  have y : G Q.u Q.v=k*P.num := by
    apply mul_left_cancel₀ hp.ne'
    rw [← mul_assoc,← x,mul_comm P.v (G _ _)]
    exact h.symm
  have p : 0 < d := by unfold d;rw [Q.eqn];positivity
  have kp : 0 < k := pos_of_mul_pos_right (x ▸ p : 0 < P.v*k) hp.le
  have l := common_factor Q (l:=k) (show k ∣ d by rw [x];exact dvd_mul_left _ _)
    (by rw [y];exact dvd_mul_right _ _)
  have t : k ≤ 36864 := Int.le_of_dvd (by decide) l
  apply le_trans _ (mul_le_mul_of_nonneg_right t P.npos.le)
  rw [← y,numerator]
  have u := Q.npos
  change Q.num^4 ≤ Q.num^4+1238496*Q.num^2*Q.v^2+8122535424*Q.num*Q.v^3+403774424064*Q.v^4
  exact ((le_add_of_nonneg_right (by positivity)).trans
    (le_add_of_nonneg_right (by positivity))).trans (le_add_of_nonneg_right (by positivity))

end A366724.Bay
#print axioms A366724.Bay.shrinks
