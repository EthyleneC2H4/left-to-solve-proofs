import ContactBox
namespace A366724.Contact
open A366724.Moving
variable {a m d : ℕ}

theorem common_dvd (m d : ℕ) : common m d ∣ cap m d :=
  Nat.dvd_gcd (Nat.gcd_dvd_left d m)
    ((Nat.gcd_dvd_right d m).trans (dvd_pow_self m (by decide : 2 ≠ 0)))

theorem cap_small (m d : ℕ) : cap m d ∣ common m d^2 :=
  gcd_pow_right_dvd_pow_gcd

theorem from_gaps (m d : ℕ) : (m+d).gcd m=common m d := by
  unfold common
  rw [Nat.gcd_comm (m+d),add_comm,Nat.gcd_add_self_right,Nat.gcd_comm]

namespace Hit
variable (h : Hit a m d)
include h

theorem div : common m d*cap m d^2 ∣ (conic a m d).natAbs := by
  have v : ((cap m d:ℕ):ℤ) ∣ (m:ℤ)^2 := by exact_mod_cast (Nat.gcd_dvd_right d (m^2))
  have w := conic_dvd h.eqn (Int.ofNat_dvd.mpr (Nat.gcd_dvd_right d m))
    (Int.ofNat_dvd.mpr (Nat.gcd_dvd_left d m)) v (Int.ofNat_dvd.mpr (Nat.gcd_dvd_left _ _))
    (Int.ofNat_dvd.mpr (common_dvd m d))
  apply Int.ofNat_dvd.mp
  rw [Nat.cast_mul,Nat.cast_pow,Int.dvd_natAbs]
  exact w

theorem height : common m d*cap m d^2 ≤ 10^8*a^8*m^2 := by
  rcases le_or_gt (100*a) m with big|small
  · exact (Nat.le_of_dvd (h.size big).1 h.div).trans (h.size big).2
  have mp := h.hl
  have dp := h.positive
  have ap := h.ha
  have e : common m d ≤ m := Nat.gcd_le_right _ mp
  have r : cap m d ≤ 5*m := (Nat.gcd_le_left _ dp).trans
    (by have := h.right;omega)
  have t := Nat.mul_le_mul e (Nat.pow_le_pow_left r 2)
  have z := Nat.le_self_pow (by decide : 8≠0) a
  have p := Nat.mul_le_mul_right (m^2) (show 25*m ≤ 10^8*a^8 by omega)
  linarith only [t,p]

theorem fifth : cap m d^5 ≤ 10^16*a^16*m^4 := by
  have e := Nat.pow_le_pow_left h.height 2
  have g : cap m d ≤ common m d^2 := Nat.le_of_dvd (pow_pos (Nat.gcd_pos_of_pos_right _ h.hl) 2) (cap_small m d)
  have z := Nat.mul_le_mul_right (cap m d^4) g
  linarith only [e,z]

theorem ordinary_lower : m+d ≤ (10*a)^17*common m d^7 := by
  have w := h.bounds.1
  rwa [from_gaps] at w

end Hit
end A366724.Contact
#print axioms A366724.Contact.Hit.height
#print axioms A366724.Contact.Hit.fifth
#print axioms A366724.Contact.Hit.ordinary_lower
