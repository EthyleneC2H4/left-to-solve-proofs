import KiteBox
import Mathlib.Data.Nat.Factorial.Basic

namespace A366724.Kite
open Finset
noncomputable section

structure Supply (Z M q d e : ℕ) : Prop where
  z : 1048576 ≤ Z
  scale : M ≤ Z^68
  core : d*e=2097152*q
  area : d*e ≤ Z^134
  big : Z^14 ≤ d
  wide : Z^14 ≤ e

namespace Supply
variable {Z M q d e : ℕ}

theorem one (s : Supply Z M q d e) : 1 < Z := by have := s.z;omega
theorem base (s : Supply Z M q d e) : 1 ≤ Z := s.one.le

theorem spare (s : Supply Z M q d e) : d+e+270 ≤ q := by
  have h : 8388608 ≤ Z^14 := by
    have l := Nat.pow_le_pow_right s.base (by decide : 2 ≤ 14)
    exact le_trans (by decide : 8388608 ≤ (1048576:ℕ)^2) ((Nat.pow_le_pow_left s.z _).trans l)
  have a := h.trans s.big
  have b := h.trans s.wide
  have l := Nat.mul_le_mul_left d b
  have k := Nat.mul_le_mul_right e a
  have := s.core
  omega

theorem qpos (s : Supply Z M q d e) : 0 < q := by have := s.spare;omega

theorem space (s : Supply Z M q d e) : 32*q+1 ≤ Z^135 := by
  have u := s.core
  have v := s.area
  have h : 32*q+1 ≤ d*e := by have := s.qpos;omega
  exact h.trans (v.trans (Nat.pow_le_pow_right s.base (by decide)))

theorem other (s : Supply Z M q d e) : (d+1)*(e+1) ≤ Z^270 := by
  have l := s.spare
  have v := s.space
  rw [show 270=135+135 from rfl,pow_add]
  exact Nat.mul_le_mul (by omega) (by omega)

theorem stored (s : Supply Z M q d e) :
    2*( (d+1)*(e+1)*Z^(800*(32*q))*Z^q )+1 ≤ Z^(1000*(32*q)) := by
  have u : 1 ≤ (d+1)*(e+1)*Z^(800*(32*q))*Z^q :=
    Nat.mul_pos (Nat.mul_pos (by positivity) (pow_pos s.base _)) (pow_pos s.base _)
  refine le_trans (b:=Z*(Z^270*Z^(800*(32*q))*Z^q)) ?_ ?_
  · refine le_trans (b:=3*((d+1)*(e+1)*Z^(800*(32*q))*Z^q)) (by omega) ?_
    exact Nat.mul_le_mul (by have := s.z;omega)
      (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ s.other))
  rw [← pow_add,← pow_add,← pow_succ']
  exact Nat.pow_le_pow_right s.base (by have := s.qpos;omega)

theorem holds (s : Supply Z M q d e) :
    (2*((d+1)*(e+1)*Z^(800*(32*q))*Z^q)+1)^(32*q) <
      (Z^q+1)^((d+1)*(e+1)) := by
  apply lt_of_le_of_lt (Nat.pow_le_pow_left s.stored _)
  apply lt_of_lt_of_le _ (Nat.pow_le_pow_left (Nat.le_succ (Z^q)) _)
  rw [← pow_mul,← pow_mul]
  apply pow_lt_pow_right₀ s.one
  have t : d*e ≤ (d+1)*(e+1) := Nat.mul_le_mul (Nat.le_succ _) (Nat.le_succ _)
  have r := Nat.mul_le_mul_left q t
  rw [s.core] at r
  nlinarith only [r,show 0 < q^2 from pow_pos s.qpos _]

end Supply

end
end A366724.Kite
#print axioms A366724.Kite.Supply.spare
#print axioms A366724.Kite.Supply.space
#print axioms A366724.Kite.Supply.holds
