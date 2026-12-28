import ContactMeet
namespace A366724.Contact
open A366724.Moving
variable {a m d i j k : ℕ}

theorem convert5 (h : 1 ≤ a) (w : 0 < k) (l : m ≤ 10^16*a^16*k^5) :
    m ≤ (10*a)^17*k^7 := by
  rw [← mul_pow] at l
  exact l.trans (Nat.mul_le_mul (Nat.pow_le_pow_right (by omega) (by decide))
    (Nat.pow_le_pow_right w (by decide)))

namespace Hit
variable (h : Hit a m d)
include h

theorem enough (l : m ≤ cap m d*k) : m ≤ 10^16*a^16*k^5 := by
  apply Nat.le_of_mul_le_mul_left _ (pow_pos h.hl 4)
  have g := Nat.pow_le_pow_left l 5
  rw [mul_pow] at g
  linarith only [g,Nat.mul_le_mul_right (k^5) h.fifth]

theorem from_U : m ≤ 10^16*a^16*(U m d)^5 := by
  apply h.enough
  have f := Nat.le_of_dvd h.gp (common_dvd m d)
  exact (decomp m d).1.symm.le.trans (Nat.mul_le_mul_right _ f)

theorem from_T : m ≤ 10^16*a^16*(T m d)^5 := by
  rcases le_or_gt (100*a) m with q|q
  · exact h.enough ((show m ≤ d by have := h.left q;omega).trans_eq (decomp m d).2.2.1.symm)
  have z := Nat.le_self_pow (by decide : 16 ≠ 0) a
  have t := Nat.le_mul_of_pos_right (10^16*a^16) (pow_pos h.tp 5)
  exact le_trans (by omega) t

theorem lane (k : ℕ) (kp : 1 ≤ k) :
    m ≤ 10^16*a^16*(factor m d k)^5 := by
  have t : U m d ≤ factor m d k := by
    unfold factor
    exact (Nat.le_mul_of_pos_left _ kp).trans (Nat.le_add_left _ _)
  exact h.from_U.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left t 5))

theorem all_large :
    m ≤ (10*a)^17*(common m d)^7 ∧ m ≤ (10*a)^17*(T m d)^7 ∧
    m ≤ (10*a)^17*(U m d)^7 ∧ ∀ k, 1 ≤ k → m ≤ (10*a)^17*(factor m d k)^7 := by
  refine ⟨le_trans (Nat.le_add_right m d) h.ordinary_lower,
    convert5 h.ha h.tp h.from_T,convert5 h.ha h.up h.from_U,fun k kp ↦ ?_⟩
  exact convert5 h.ha (by unfold factor;have t := Nat.mul_pos kp h.up;omega) (h.lane k kp)

end Hit
end A366724.Contact
#print axioms A366724.Contact.Hit.from_U
#print axioms A366724.Contact.Hit.from_T
#print axioms A366724.Contact.Hit.all_large
