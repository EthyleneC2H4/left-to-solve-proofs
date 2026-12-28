import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page7 : ℕ := 0x69f5a7d69f5a7d
def roots7 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone7p0 : sweep 7 page7 roots7 0 7=true := by decide +kernel

theorem book7 : Book 7 page7 :=
  success (check_zone zone7p0) (by norm_num)
    (none 7)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book7
