import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page137 : ℕ := 0xe947252c0a78c527a42068248d2280e7ad18d8e3ce48b44328926728ca44e6e10aaf3a51c94b029e3149e9081a092348a039eb463638f3922d10ca2499ca329139b842abce947252c0a78c527a42068248d2280e7ad18d8e3ce48b44328926728ca44e6e10aaf3a51c94b029e3149e9081a092348a039eb463638f3922d10ca2499ca329139b842abc
def roots137 : Roots := [(23, 25)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone137p0 : sweep 137 page137 roots137 0 68=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone137p1 : sweep 137 page137 roots137 68 69=true := by decide +kernel

theorem book137 : Book 137 page137 :=
  success (combine (k:=137) (check_zone zone137p0) (check_zone zone137p1) (by decide) (by decide)) (by norm_num)
    (more (r:=23) (t:=25) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 137))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book137
