import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page83 : ℕ := 0x428efea17a3326324ab384a452c0230369d94926c10a3bfa85e8cc98c92ace12914b008c0da765249b805186884e1cec036504a000fbf21e258cc1ad20b201461a213873b00d94128003efc878963306b482c
def roots83 : Roots := [(45, 39)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone83p0 : sweep 83 page83 roots83 0 83=true := by decide +kernel

theorem book83 : Book 83 page83 :=
  success (check_zone zone83p0) (by norm_num)
    (more (r:=45) (t:=39) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 83))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book83
