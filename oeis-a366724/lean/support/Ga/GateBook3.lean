import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page3 : ℕ := 0xdde7b7
def roots3 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone3p0 : sweep 3 page3 roots3 0 3=true := by decide +kernel

theorem book3 : Book 3 page3 :=
  success (check_zone zone3p0) (by norm_num)
    (none 3)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book3
