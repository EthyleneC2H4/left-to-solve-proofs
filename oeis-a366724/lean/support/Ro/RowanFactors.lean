import RowanDescent
import Mathlib.Tactic.NormNum.Prime

/- RowanHalving -/
section
namespace A366724.Rowan
open Elm
noncomputable section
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
end A366724.Rowan
#print axioms A366724.Rowan.clear_dup
end

/- RowanGCD -/
section
/-! Common divisors in duplication on the 3/2 elliptic curve. -/
namespace A366724.Rowan
open Elm


theorem discriminant (u v : ℤ) :
    284069144642052310244352*v^6=
    -(4*der u v-(3*u-v)^2)*der u v^2-
    (4*(3*u-v)^3+27*F u v-18*(3*u-v)*der u v)*F u v := by
  unfold F der
  ring

theorem derivative_eq (u v : ℤ) :
    der u v^2=G u v+4*F u v*(2*u-v) := by
  unfold F G der
  ring

theorem peel {p g c : ℕ} (hp : p.Prime) (v : ¬p ∣ c) (f : g^2 ∣ p*c) : g^2 ∣ c := by
  have h : p.Coprime g := hp.coprime_iff_not_dvd.mpr (by
    intro a
    have y := (pow_dvd_pow_of_dvd a 2).trans f
    rw [pow_two] at y
    exact v (Nat.dvd_of_mul_dvd_mul_left hp.pos y))
  exact (h.symm.pow_left 2).dvd_of_dvd_mul_left f

set_option maxHeartbeats 6500000 in
theorem small_disc {g : ℕ} (u : g^2 ∣ 1136276578568209240977408) : g ∣ 192 := by
  have e1 := peel (by norm_num : Nat.Prime 11) (c:=103297870778928112816128) (by decide) u
  have e2 := peel (by norm_num : Nat.Prime 224443) (c:=460241000070967296) (by decide) e1
  have e3 := peel (by norm_num : Nat.Prime 1683271) (c:=273420619776) (by decide) e2
  have e4 := peel (by norm_num : Nat.Prime 7417009) (c:=36864) (by decide) e3
  exact (Nat.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp (show g^2 ∣ 192^2 from e4)

theorem gcd_cover {l a b : ℤ} (e : l ∣ a^2) (s : l ∣ b^2) :
    l ∣ (Int.gcd a b:ℤ)^2 := by
  have u : l ∣ a*b := (Int.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp
    (by rw [mul_pow,pow_two l];exact mul_dvd_mul e s)
  let r := Int.gcdA a b
  let t := Int.gcdB a b
  rw [Int.gcd_eq_gcd_ab,show (a*r+b*t)^2=a^2*r^2+a*b*(2*r*t)+b^2*t^2 by ring]
  exact dvd_add (dvd_add (dvd_mul_of_dvd_left e _) (dvd_mul_of_dvd_left u _)) (dvd_mul_of_dvd_left s _)

end A366724.Rowan
#print axioms A366724.Rowan.small_disc
#print axioms A366724.Rowan.gcd_cover
end

/- RowanGCDStep -/
section
namespace A366724.Rowan
open Elm

variable (P Q : Base)

theorem Base.cop_num : IsCoprime P.num P.v := by
  exact P.cop

theorem Base.cop_G : IsCoprime (G P.u P.v) P.v := by
  apply IsCoprime.of_add_mul_right_left (z:= -104150000*P.u^2*P.v-815704223392*P.u*P.v^2-2711397772888304*P.v^3)
  convert P.cop.pow_left (m:=4) using 1
  unfold G
  ring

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
  have k : g^2 ∣ 1136276578568209240977408*P.v^6 := by
    obtain ⟨r,hr⟩ := v
    obtain ⟨s,hs⟩ := u
    refine ⟨-4*(4*der P.u P.v-(3*P.u-P.v)^2)*s-
      (4*(3*P.u-P.v)^3+27*F P.u P.v-18*(3*P.u-P.v)*der P.u P.v)*r,?_⟩
    linear_combination 4*discriminant P.u P.v - 4*(4*der P.u P.v-(3*P.u-P.v)^2)*hs-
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
theorem extract_dup (h : Double P Q) : ∃ k : ℤ, 0 < k ∧ k ≤ 36864 ∧ G Q.u Q.v=k*P.num ∧ 4*F Q.u Q.v*Q.v=P.v*k := by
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
  exact ⟨k,kp,t,y,x⟩


end A366724.Rowan
#print axioms A366724.Rowan.common_bound
#print axioms A366724.Rowan.extract_dup
end
