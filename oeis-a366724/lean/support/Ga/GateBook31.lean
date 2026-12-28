import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page31 : ℕ := 0xa4175d744cc5ea3a89daf54075da94ca276bd501d76a532905d75d13317a8e
def roots31 : Roots := [(12, 18)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone31p0 : sweep 31 page31 roots31 0 31=true := by decide +kernel

theorem book31 : Book 31 page31 :=
  success (check_zone zone31p0) (by norm_num)
    (more (r:=12) (t:=18) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 31))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book31
