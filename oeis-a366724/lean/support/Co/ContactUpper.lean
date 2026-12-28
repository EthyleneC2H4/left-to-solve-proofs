import ContactCount
namespace A366724.Contact
open A366724.Moving
variable {a m d : ℕ}

namespace Hit
variable (h : Hit a m d)
include h

theorem to_cap : common m d^2 ∣ cap m d*(C a).natAbs := by
  have r := mul_dvd_mul (dvd_refl (common m d)) h.tangent_part
  rw [← sq,← mul_assoc,(decomp m d).2.1] at r
  have p : common m d^2 ∣ m^2 := pow_dvd_pow_of_dvd (Nat.gcd_dvd_right _ _) 2
  have g := Nat.dvd_gcd r (dvd_mul_of_dvd_left p (C a).natAbs)
  rwa [Nat.gcd_mul_right] at g

theorem top : common m d^5 ≤ 10^12*a^14*m^2 := by
  obtain ⟨z,t⟩ := slope_size h.ha
  have g := Nat.le_of_dvd (mul_pos h.gp (Int.natAbs_pos.mpr z.ne')) h.to_cap
  have l := g.trans (Nat.mul_le_mul_left _ t)
  have r := Nat.mul_le_mul_left (common m d) (Nat.pow_le_pow_left l 2)
  have s := Nat.mul_le_mul_right (82^2*a^6) h.height
  linarith only [r,s,Nat.zero_le (a^14*m^2)]

theorem big_reduced : m^3 ≤ 10^12*a^14*(U m d)^5 := by
  apply Nat.le_of_mul_le_mul_left _ (pow_pos h.hl 2)
  have e := Nat.mul_le_mul_right ((U m d)^5) h.top
  rw [← mul_pow,(decomp m d).1] at e
  linarith only [e]

theorem large_factor (k : ℕ) (kp : 1 ≤ k) :
    m^3 ≤ 10^12*a^14*(factor m d k)^5 := by
  have f : U m d ≤ factor m d k :=
    (Nat.le_mul_of_pos_left _ kp).trans (Nat.le_add_left _ _)
  exact h.big_reduced.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left f _))

theorem U_lift : (U m d)^2 ∣ N m d := by
  apply (Nat.mul_dvd_mul_iff_left h.gp).mp
  rw [(decomp m d).2.2.2]
  exact (mul_dvd_mul (cap_small m d) (dvd_refl _)).trans
    (dvd_of_eq (by rw [← mul_pow,(decomp m d).1]))

theorem main_root : (U m d:ℤ)^2 ∣ R a d := by
  have x := Int.dvd_natAbs.mp (Int.ofNat_dvd.mpr (h.U_lift.trans h.split.2))
  rwa [Nat.cast_pow] at x

end Hit
end A366724.Contact
#print axioms A366724.Contact.Hit.top
#print axioms A366724.Contact.Hit.big_reduced
#print axioms A366724.Contact.Hit.main_root
