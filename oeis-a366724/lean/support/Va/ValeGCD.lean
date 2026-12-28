import ValeHalving
import Mathlib.Tactic.NormNum.Prime

/-! Common divisors in duplication on the fourth-ray elliptic curve. -/
namespace A366724.Vale
open Elm

def der (u v : ℤ) := 3*u^2-6*u*v-3453984*v^2

theorem discriminant (u v : ℤ) :
    7487949266998539182604288*v^6=
    (4*der u v-(3*u-3*v)^2)*der u v^2+
    (4*(3*u-3*v)^3+27*F u v-18*(3*u-3*v)*der u v)*F u v := by
  unfold F der
  ring

theorem numerator (u v : ℤ) :
    G u v = u^4+6907968*u^2*v^2+4213000230912*u*v^3+5610505125888*v^4 := by
  unfold G
  ring

theorem derivative_eq (u v : ℤ) :
    der u v^2=G u v+4*F u v*(2*u-3*v) := by
  unfold F G der
  ring

theorem peel {p g c : ℕ} (hp : p.Prime) (v : ¬p ∣ c) (f : g^2 ∣ p*c) : g^2 ∣ c := by
  have h : p.Coprime g := hp.coprime_iff_not_dvd.mpr (by
    intro a
    have y := (pow_dvd_pow_of_dvd a 2).trans f
    rw [pow_two] at y
    exact v (Nat.dvd_of_mul_dvd_mul_left hp.pos y))
  exact (h.symm.pow_left 2).dvd_of_dvd_mul_left f

theorem small_disc {g : ℕ} (u : g^2 ∣ 29951797067994156730417152) : g ∣ 4608 := by
  rw [show 29951797067994156730417152=11*(739*(5953*(43291*(224443*(3*4608^2))))) by decide] at u
  have e1 := peel (by norm_num : Nat.Prime 11) (c:=2722890642544923339128832) (by decide) u
  have e2 := peel (by norm_num : Nat.Prime 739) (c:=3684561085987717644288) (by decide) e1
  have e3 := peel (by norm_num : Nat.Prime 5953) (c:=618941892489117696) (by decide) e2
  have e4 := peel (by norm_num : Nat.Prime 43291) (c:=14297241747456) (by decide) e3
  have e5 := peel (by norm_num : Nat.Prime 224443) (c:=63700992) (by decide) e4
  let d := g.gcd 4608
  have p : 0 < d := Nat.gcd_pos_of_pos_right _ (by decide)
  have a : d*(g/d)=g := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
  have b : d*(4608/d)=4608 := Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _)
  have f : (g/d)^2 ∣ 3*(4608/d)^2 := by
    apply Nat.dvd_of_mul_dvd_mul_left (pow_pos p 2)
    rw [← mul_pow,a,mul_left_comm,← mul_pow,b]
    exact e5
  have c := Nat.coprime_div_gcd_div_gcd p
  have z := ((c.pow_left 2).pow_right 2).dvd_of_dvd_mul_right f
  have w : g/d=1 := by
    have t := Nat.le_of_dvd (by decide : 0 < 3) z
    have s : ∀ i : Fin 4, i.val^2 ∣ 3 → i.val=1 := by decide
    exact s ⟨_,by nlinarith [Nat.le_self_pow (by decide : 2 ≠ 0) (g/d)]⟩ z
  rw [w,mul_one] at a
  exact dvd_trans (dvd_of_eq a.symm) (Nat.gcd_dvd_right g 4608)

theorem gcd_cover {l a b : ℤ} (e : l ∣ a^2) (s : l ∣ b^2) :
    l ∣ (Int.gcd a b:ℤ)^2 := by
  have u : l ∣ a*b := (Int.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp
    (by rw [mul_pow,pow_two l];exact mul_dvd_mul e s)
  let r := Int.gcdA a b
  let t := Int.gcdB a b
  rw [Int.gcd_eq_gcd_ab,show (a*r+b*t)^2=a^2*r^2+a*b*(2*r*t)+b^2*t^2 by ring]
  exact dvd_add (dvd_add (dvd_mul_of_dvd_left e _) (dvd_mul_of_dvd_left u _)) (dvd_mul_of_dvd_left s _)

end A366724.Vale
#print axioms A366724.Vale.small_disc
#print axioms A366724.Vale.gcd_cover
