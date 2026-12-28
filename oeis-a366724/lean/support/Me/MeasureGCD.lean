import BayHalving
import Mathlib.Tactic.NormNum.Prime

/-! Common divisors in duplication on the second elliptic curve. -/
namespace A366724.Bay
open Elm

def der (u v : ℤ) := 3*u^2-2*u*v-619256*v^2

theorem discriminant (u v : ℤ) :
    26827005093308605440*v^6=
    (4*der u v-(3*u-v)^2)*der u v^2+
    (4*(3*u-v)^3+27*F u v-18*(3*u-v)*der u v)*F u v := by
  unfold F der
  ring

theorem numerator (u v : ℤ) :
    G u v = (u-2*v)^4+1238496*(u-2*v)^2*v^2+8122535424*(u-2*v)*v^3+403774424064*v^4 := by
  unfold G
  ring

theorem derivative_eq (u v : ℤ) :
    der u v^2=G u v+4*F u v*(2*u+v) := by
  unfold F G der
  ring

theorem peel {p g c : ℕ} (hp : p.Prime) (v : ¬p ∣ c) (f : g^2 ∣ p*c) : g^2 ∣ c := by
  have h : p.Coprime g := hp.coprime_iff_not_dvd.mpr (by
    intro a
    have y := (pow_dvd_pow_of_dvd a 2).trans f
    rw [pow_two] at y
    exact v (Nat.dvd_of_mul_dvd_mul_left hp.pos y))
  exact (h.symm.pow_left 2).dvd_of_dvd_mul_left f

theorem small_disc {g : ℕ} (u : g^2 ∣ 107308020373234421760) : g ∣ 192 := by
  rw [show 107308020373234421760=5*(17*(7229*(21107*(224443*192^2)))) by decide] at u
  have e := peel (by norm_num : Nat.Prime 5) (c:=17*(7229*(21107*(224443*192^2)))) (by decide) u
  have a := peel (by norm_num : Nat.Prime 17) (c:=7229*(21107*(224443*192^2))) (by decide) e
  have b := peel (by norm_num : Nat.Prime 7229) (c:=21107*(224443*192^2)) (by decide) a
  have r := peel (by norm_num : Nat.Prime 21107) (c:=224443*192^2) (by decide) b
  have t := peel (by norm_num : Nat.Prime 224443) (c:=192^2) (by decide) r
  exact (Nat.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp t

theorem gcd_cover {l a b : ℤ} (e : l ∣ a^2) (s : l ∣ b^2) :
    l ∣ (Int.gcd a b:ℤ)^2 := by
  have u : l ∣ a*b := (Int.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp
    (by rw [mul_pow,pow_two l];exact mul_dvd_mul e s)
  let r := Int.gcdA a b
  let t := Int.gcdB a b
  rw [Int.gcd_eq_gcd_ab,show (a*r+b*t)^2=a^2*r^2+a*b*(2*r*t)+b^2*t^2 by ring]
  exact dvd_add (dvd_add (dvd_mul_of_dvd_left e _) (dvd_mul_of_dvd_left u _)) (dvd_mul_of_dvd_left s _)

end A366724.Bay
#print axioms A366724.Bay.small_disc
#print axioms A366724.Bay.gcd_cover
