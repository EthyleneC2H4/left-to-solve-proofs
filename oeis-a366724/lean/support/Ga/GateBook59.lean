import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page59 : ℕ := 0x694fbc08831116d0e34a2956428301a53ef0220c445b438d28a5590a0c939c13b9522a2120654e0e4e80187e4e704ee548a884819538393a0061f
def roots59 : Roots := [(58, 41)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone59p0 : sweep 59 page59 roots59 0 59=true := by decide +kernel

theorem book59 : Book 59 page59 :=
  success (check_zone zone59p0) (by norm_num)
    (more (r:=58) (t:=41) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 59))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book59
