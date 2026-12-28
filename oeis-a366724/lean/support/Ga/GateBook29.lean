import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page29 : ℕ := 0x5b928452c254a616e4a114b095298739a1c1422b9235ce6870508ae48d
def roots29 : Roots := [(21, 1)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone29p0 : sweep 29 page29 roots29 0 29=true := by decide +kernel

theorem book29 : Book 29 page29 :=
  success (check_zone zone29p0) (by norm_num)
    (more (r:=21) (t:=1) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 29))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book29
