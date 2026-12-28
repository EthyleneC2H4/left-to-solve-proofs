import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page199 : ℕ := 0x37be326344224860a87c04d43d12613121078d664f86012e9b667521d6860de404a17b7864e7894316000c0b4d58503908b3cb70334f1382134cb534ac5230c5c34705c081f24a808c3f5542f1caf48bc842e24ad93222b1c0dac2b2a28c281ab1bb95837be326344224860a87c04d43d12613121078d664f86012e9b667521d6860de404a17b7864e7894316000c0b4d58503908b3cb70334f1382134cb534ac5230c5c34705c081f24a808c3f5542f1caf48bc842e24ad93222b1c0dac2b2a28c281ab1bb958
def roots199 : Roots := [(57, 118)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone199p0 : sweep 199 page199 roots199 0 66=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone199p1 : sweep 199 page199 roots199 66 66=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone199p2 : sweep 199 page199 roots199 132 67=true := by decide +kernel

theorem book199 : Book 199 page199 :=
  success (combine (k:=199) (check_zone zone199p0) (combine (k:=133) (check_zone zone199p1) (check_zone zone199p2) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=57) (t:=118) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 199))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book199
