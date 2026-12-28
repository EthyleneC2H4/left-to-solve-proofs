import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page43 : ℕ := 0x4dc2865fd1035c545b1741370a197f440d71516c5d04dc2865fd1035c545b1741370a197f440d71516c5d
def roots43 : Roots := [(40, 14)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone43p0 : sweep 43 page43 roots43 0 43=true := by decide +kernel

theorem book43 : Book 43 page43 :=
  success (check_zone zone43p0) (by norm_num)
    (more (r:=40) (t:=14) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 43))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book43
