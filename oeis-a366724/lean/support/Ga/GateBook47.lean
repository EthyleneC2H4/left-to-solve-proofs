import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page47 : ℕ := 0x13018447cc2e8c516ae568bc4c06111f30ba3145ab95a2f13018447cc2e8c516ae568bc4c06111f30ba3145ab95a2f
def roots47 : Roots := [(41, 29)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone47p0 : sweep 47 page47 roots47 0 47=true := by decide +kernel

theorem book47 : Book 47 page47 :=
  success (check_zone zone47p0) (by norm_num)
    (more (r:=41) (t:=29) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 47))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book47
