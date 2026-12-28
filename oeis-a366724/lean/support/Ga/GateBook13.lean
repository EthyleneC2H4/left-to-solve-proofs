import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page13 : ℕ := 0xa1f225463244ca1f225463244c
def roots13 : Roots := [(5, 4)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone13p0 : sweep 13 page13 roots13 0 13=true := by decide +kernel

theorem book13 : Book 13 page13 :=
  success (check_zone zone13p0) (by norm_num)
    (more (r:=5) (t:=4) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 13))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book13
