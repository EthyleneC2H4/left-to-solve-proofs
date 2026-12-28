import ContactSign
import MoveSmall
namespace A366724.Contact
open A366724.Moving
variable {a m d : ℕ}

abbrev Hit (a m d : ℕ) := Actual a (m+d) m
def common (m d : ℕ) := d.gcd m
def cap (m d : ℕ) := d.gcd (m^2)

namespace Hit
variable (h : Hit a m d)
include h

theorem eqn : kernel a m d := reflected.mp h.eq

theorem positive : 0 < d := by have t := h.fall;omega

theorem right : 10*d < 43*m := by
  have hm := h.hl
  have y : 2*(m+d)^4 < (m+d+m)^4 :=
    Quartic.power_cut h.ha h.hl (by
      change P (a+(m+d))-P a=P (a+(m+d)+m)-P (a+(m+d))
      linarith only [h.eq])
  by_contra! z
  have v := Nat.pow_le_pow_left (show 53*(m+d+m) ≤ 63*(m+d) by omega) 4
  linarith only [v,y,Nat.zero_le ((m+d)^4)]

theorem left (w : 100*a ≤ m) : 4*m ≤ d := by
  have ha := h.ha
  have hm := h.hl
  have t : 0 ≤ P a := by
    rcases eq_or_lt_of_le ha with e|e
    · rw [← e];decide
    exact (show 0 ≤ (a:ℤ)^4 by positivity).trans (Short.quartic e).1.le
  have l := (Short.quartic (show 2 ≤ a+(m+d)+m by omega)).1
  have r := (Short.quartic (show 2 ≤ a+(m+d) by omega)).2
  have k : (a+(m+d)+m)^4 < 2*(a+(m+d)+1)^4 := by
    apply Int.ofNat_lt.mp
    rw [Nat.cast_pow,Nat.cast_mul,Nat.cast_ofNat,Nat.cast_pow,Nat.cast_add_one]
    linarith only [l,r,t,h.eq]
  by_contra! q
  have p := Nat.pow_le_pow_left (show 119*(a+(m+d)+1) ≤ 100*(a+(m+d)+m) by omega) 4
  linarith only [p,k,Nat.zero_le ((a+(m+d)+1)^4)]

theorem size (w : 100*a ≤ m) :
    0 < (conic a m d).natAbs ∧ (conic a m d).natAbs ≤ 10^8*a^8*m^2 := by
  have t : (100:ℤ)*a ≤ m := by exact_mod_cast w
  have y : (4:ℤ)*m ≤ d := by exact_mod_cast h.left w
  have u : (10:ℤ)*d ≤ 43*m := by exact_mod_cast h.right.le
  have j : (1:ℤ) ≤ a := by exact_mod_cast h.ha
  have r : (0:ℤ) < |conic a m d| ∧ |conic a m d| ≤ 10^8*(a:ℤ)^8*(m:ℤ)^2 := by
    rcases le_or_gt (3:ℤ) a with p|p
    · obtain ⟨l,v⟩ := sign p t y u
      rw [abs_of_neg l]
      exact ⟨neg_pos.mpr l,by linarith only [v]⟩
    have e := tiny_sign j (by omega) t y u
    rw [abs_of_pos e.1]
    exact e
  rw [← Int.natCast_natAbs] at r
  exact_mod_cast r

end Hit
end A366724.Contact
#print axioms A366724.Contact.Hit.right
#print axioms A366724.Contact.Hit.size
