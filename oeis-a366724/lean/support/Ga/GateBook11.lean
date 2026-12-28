import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page11 : ℕ := 0x7de7f5f79fd7de7f5f79fd
def roots11 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone11p0 : sweep 11 page11 roots11 0 11=true := by decide +kernel

theorem book11 : Book 11 page11 :=
  success (check_zone zone11p0) (by norm_num)
    (none 11)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book11
