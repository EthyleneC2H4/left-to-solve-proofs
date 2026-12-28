import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page79 : ℕ := 0x600d350ac2288cc160a6adc0984a72030758c11992be1404c320421c5a28e1e40c0151300a74299600d350ac2288cc160a6adc0984a72030758c11992be1404c320421c5a28e1e40c0151300a74299
def roots79 : Roots := [(44, 62)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone79p0 : sweep 79 page79 roots79 0 79=true := by decide +kernel

theorem book79 : Book 79 page79 :=
  success (check_zone zone79p0) (by norm_num)
    (more (r:=44) (t:=62) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 79))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book79
