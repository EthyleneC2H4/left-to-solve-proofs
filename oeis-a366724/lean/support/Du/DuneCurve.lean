import DuneCore

/- DunePrime -/
section
namespace A366724.Dune
open Finset 
noncomputable section

/- Modular powers are adapted from the local BirchPrime. -/


def rem (a p : ℕ) : ℕ → ℕ → ℕ
  | 0,_ => 1%p
  | k+1,n => ((rem a p k (n/2))^2*a^(n%2))%p

theorem rem_eq (a p k n : ℕ) (l : n < 2^k) : rem a p k n=a^n%p := by
  induction k generalizing n with
  | zero =>
    rw [show n=0 by simp at l;omega,rem,pow_zero]
  | succ k ih =>
    rw [pow_succ] at l
    rw [rem,ih _ (by omega)]
    have g := ((Nat.mod_modEq (a^(n/2)) p).pow 2).mul_right (a^(n%2))
    rw [← pow_mul,← pow_add,show n/2*2+n%2=n by omega] at g
    exact g

theorem power {p a n : ℕ} (s : 1 < p) :
    (a:ZMod p)^n=1 ↔ a^n%p=1 := by
  rw [← Nat.cast_pow,← Nat.cast_one (R:=ZMod p),ZMod.natCast_eq_natCast_iff]
  exact show a^n%p=1%p ↔ _ from by rw [Nat.mod_eq_of_lt s]

theorem not_power {p a n : ℕ} (s : 1 < p) (e : a^n%p ≠ 1) : (a:ZMod p)^n ≠ 1 :=
  mt (power s).mp e




set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime275209087 : Nat.Prime 275209087 := by
  apply lucas_primality _ ((3:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 30 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 275209087-1=2*(3*(109*(420809))) by decide] at t
  have f : q=2 ∨ q=3 ∨ q=109 ∨ q=420809 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
    · exact Or.inr (Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))))
  rcases f with rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 30 _ (by decide)] <;> decide +kernel



set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime1100836349 : Nat.Prime 1100836349 := by
  apply lucas_primality _ ((2:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 32 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 1100836349-1=2^2*(275209087) by decide] at t
  have f : q=2 ∨ q=275209087 := by
    rw [h.dvd_mul] at t
    rcases t with r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp (h.dvd_of_dvd_pow r))
    · exact Or.inr (((Nat.prime_dvd_prime_iff_eq h prime275209087).mp r))
  rcases f with rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 32 _ (by decide)] <;> decide +kernel



set_option maxHeartbeats 2800000 in
set_option maxRecDepth 30000 in
theorem prime310435850419 : Nat.Prime 310435850419 := by
  apply lucas_primality _ ((2:ℕ):ZMod _)
  · apply (power (by decide)).mpr
    rw [← rem_eq _ _ 40 _ (by decide)]
    decide +kernel
  intro q h t
  rw [show 310435850419-1=2*(3*(47*(1100836349))) by decide] at t
  have f : q=2 ∨ q=3 ∨ q=47 ∨ q=1100836349 := by
    rw [h.dvd_mul,h.dvd_mul,h.dvd_mul] at t
    rcases t with r|r|r|r
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)
    · exact Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r))
    · exact Or.inr (Or.inr (Or.inl ((Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp r)))
    · exact Or.inr (Or.inr (Or.inr (((Nat.prime_dvd_prime_iff_eq h prime1100836349).mp r))))
  rcases f with rfl|rfl|rfl|rfl <;> apply not_power (by decide) <;>
    rw [← rem_eq _ _ 40 _ (by decide)] <;> decide +kernel

end
end A366724.Dune
#print axioms A366724.Dune.prime275209087
#print axioms A366724.Dune.prime1100836349
#print axioms A366724.Dune.prime310435850419
end

/- DuneDiscriminant -/
section
namespace A366724.Dune
open Finset 
noncomputable section

/- Integer identities and reduction of common factors follow the local RowanGCD. -/



theorem discriminant (u v : ℤ) :
    (-14171911163362429494286265164800)*v^6=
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
theorem small_disc {g : ℕ} (u : g^2 ∣ 56687644653449717977145060659200) : g ∣ 960 := by
  have e1 := peel (by norm_num : Nat.Prime 173) (c:=327674246551732473856329830400) (by decide) u
  have e2 := peel (by norm_num : Nat.Prime 199) (c:=1646604254028806401288089600) (by decide) e1
  have e3 := peel (by norm_num : Nat.Prime 25643) (c:=64212621535265234227200) (by decide) e2
  have e4 := peel (by norm_num : Nat.Prime 224443) (c:=286097679746150400) (by decide) e3
  have e5 := peel prime310435850419 (c:=921600) (by decide) e4
  exact (Nat.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp (show g^2 ∣ 960^2 from e5)

theorem gcd_cover {l a b : ℤ} (e : l ∣ a^2) (s : l ∣ b^2) :
    l ∣ (Int.gcd a b:ℤ)^2 := by
  have u : l ∣ a*b := (Int.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp
    (by rw [mul_pow,pow_two l];exact mul_dvd_mul e s)
  let r := Int.gcdA a b
  let t := Int.gcdB a b
  rw [Int.gcd_eq_gcd_ab,show (a*r+b*t)^2=a^2*r^2+a*b*(2*r*t)+b^2*t^2 by ring]
  exact dvd_add (dvd_add (dvd_mul_of_dvd_left e _) (dvd_mul_of_dvd_left u _)) (dvd_mul_of_dvd_left s _)

end
end A366724.Dune
#print axioms A366724.Dune.discriminant
#print axioms A366724.Dune.derivative_eq
#print axioms A366724.Dune.small_disc
#print axioms A366724.Dune.gcd_cover
end

/- DuneBound -/
section
namespace A366724.Dune
open Finset 
noncomputable section

/- The denominator argument is adapted from RowanGCDStep. -/


variable (P Q : Base)

theorem Base.cop_num : IsCoprime P.num P.v := by
  exact P.cop

theorem Base.cop_G : IsCoprime (G P.u P.v) P.v := by
  apply IsCoprime.of_add_mul_right_left (z:= -1672204592*P.u^2*P.v-5796394940974240*P.u*P.v^2-696168851905984496*P.v^3)
  convert P.cop.pow_left (m:=4) using 1
  unfold G
  ring

def overlap := Int.gcd (2*P.w) (der P.u P.v)

theorem common_bound : overlap P ∣ 960 := by
  let g : ℤ := overlap P
  have v : g^2 ∣ 4*F P.u P.v := by
    rw [P.eqn,show 4*P.w^2=(2*P.w)^2 by ring]
    exact pow_dvd_pow_of_dvd (Int.gcd_dvd_left _ _) 2
  have u : g^2 ∣ der P.u P.v^2 := pow_dvd_pow_of_dvd (Int.gcd_dvd_right _ _) 2
  have a : g^2 ∣ G P.u P.v := by
    rw [derivative_eq] at u
    exact (dvd_add_left (dvd_mul_of_dvd_left v _)).mp u
  have k : g^2 ∣ (-56687644653449717977145060659200)*P.v^6 := by
    obtain ⟨r,hr⟩ := v
    obtain ⟨s,hs⟩ := u
    refine ⟨-4*(4*der P.u P.v-(3*P.u-P.v)^2)*s-
      (4*(3*P.u-P.v)^3+27*F P.u P.v-18*(3*P.u-P.v)*der P.u P.v)*r,?_⟩
    linear_combination 4*discriminant P.u P.v - 4*(4*der P.u P.v-(3*P.u-P.v)^2)*hs-
      (4*(3*P.u-P.v)^3+27*F P.u P.v-18*(3*P.u-P.v)*der P.u P.v)*hr
  have b := (P.cop_G.of_isCoprime_of_dvd_left a).pow_right.dvd_of_dvd_mul_right k
  apply small_disc
  unfold g at b
  rw [dvd_neg] at b
  exact_mod_cast b

theorem common_factor {l : ℤ} (v : l ∣ 4*F P.u P.v*P.v) (u : l ∣ G P.u P.v) : l ∣ 921600 := by
  have a := (P.cop_G.of_isCoprime_of_dvd_left u).dvd_of_dvd_mul_right v
  have y : l ∣ der P.u P.v^2 := by rw [derivative_eq];exact dvd_add u (dvd_mul_of_dvd_left a _)
  rw [P.eqn,show 4*P.w^2=(2*P.w)^2 by ring] at a
  have d : ((overlap P:ℤ)) ∣ 960 := by exact_mod_cast common_bound P
  exact (gcd_cover a y).trans (pow_dvd_pow_of_dvd d 2)

variable {P Q}
theorem extract_dup (h : Double P Q) : ∃ k : ℤ, 0 < k ∧ k ≤ 921600 ∧ G Q.u Q.v=k*P.num ∧ 4*F Q.u Q.v*Q.v=P.v*k := by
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
  have t : k ≤ 921600 := Int.le_of_dvd (by decide) l
  exact ⟨k,kp,t,y,x⟩

end
end A366724.Dune
#print axioms A366724.Dune.common_bound
#print axioms A366724.Dune.common_factor
#print axioms A366724.Dune.extract_dup
end

/- DuneEmpty -/
section
namespace A366724.Dune
open Finset 
noncomputable section

variable {a b c d e u v w q k l m i j t : ℤ} {x y z s : ℚ}

theorem smaller {P Q : Base} (h : Double P Q) : Q.u < P.u := by
  obtain ⟨k,_,b,z,_⟩ := extract_dup h
  have m : 100 ≤ Q.u := by have := Q.lower; have := Q.vp; omega
  have g : 0 < Q.u := by omega
  have t := Q.vp
  have u : Q.u^4 ≤ G Q.num Q.v := by
    unfold G Base.num
    apply sub_nonneg.mp
    ring_nf
    positivity
  have s : 921600 < Q.u^3 := lt_of_lt_of_le
    (by decide : (921600:ℤ)<100^3) (pow_le_pow_left₀ (by decide) m _)
  have y := mul_lt_mul_of_pos_right s g
  rw [Base.num,z,Base.num] at u
  have a : 0 < P.u := by have := P.lower;have := P.vp;omega
  have i := mul_le_mul_of_nonneg_right b a.le
  linarith only [i,y,u]

theorem none (f : Checked) (n : ℕ) (P : Base) (p : P.u ≤ n) : False := by
  induction n generalizing P with
  | zero => have := P.lower;have := P.vp;omega
  | succ n ih =>
    obtain ⟨Q,t⟩ := half_coord f P
    have y := smaller (clear_dup t)
    exact ih Q (by omega)

theorem no_affine (f : Checked) (x y : ℚ) : y^2≠cubic x := by
  intro e
  obtain ⟨P,_,_,_⟩ := model e
  exact none f P.u.natAbs P (by omega)

end
end A366724.Dune
#print axioms A366724.Dune.smaller
#print axioms A366724.Dune.none
#print axioms A366724.Dune.no_affine
end
