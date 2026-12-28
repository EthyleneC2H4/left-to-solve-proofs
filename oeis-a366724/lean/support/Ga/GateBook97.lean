import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page97 : ℕ := 0x10b20097479940c07bb55858c68115911e1005830d9a8c8314bbab00f6c15c102204a60288438941e22aa0a00618ac55b10b20097479940c07bb55858c68115911e1005830d9a8c8314bbab00f6c15c102204a60288438941e22aa0a00618ac55b
def roots97 : Roots := [(20, 37)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone97p0 : sweep 97 page97 roots97 0 97=true := by decide +kernel

theorem book97 : Book 97 page97 :=
  success (check_zone zone97p0) (by norm_num)
    (more (r:=20) (t:=37) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 97))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book97
