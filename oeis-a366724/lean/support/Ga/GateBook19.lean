import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page19 : ℕ := 0x297e25c5f0a5f89717c297e25c5f0a5f89717c
def roots19 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone19p0 : sweep 19 page19 roots19 0 19=true := by decide +kernel

theorem book19 : Book 19 page19 :=
  success (check_zone zone19p0) (by norm_num)
    (none 19)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book19
