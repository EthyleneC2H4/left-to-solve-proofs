import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page37 : ℕ := 0xfbcd4fb3fbceffefb37ef353ecfef3bffbecdfbcd4fb3fbceffefb37ef353ecfef3bffbecd
def roots37 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone37p0 : sweep 37 page37 roots37 0 37=true := by decide +kernel

theorem book37 : Book 37 page37 :=
  success (check_zone zone37p0) (by norm_num)
    (none 37)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book37
