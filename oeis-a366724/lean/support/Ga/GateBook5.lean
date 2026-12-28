import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page5 : ℕ := 0x9e6799e679
def roots5 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone5p0 : sweep 5 page5 roots5 0 5=true := by decide +kernel

theorem book5 : Book 5 page5 :=
  success (check_zone zone5p0) (by norm_num)
    (none 5)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book5
