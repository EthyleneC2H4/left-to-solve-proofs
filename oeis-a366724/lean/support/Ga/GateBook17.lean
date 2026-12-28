import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page17 : ℕ := 0x938d3d6ba4e34f5ae938d3d6ba4e34f5ae
def roots17 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone17p0 : sweep 17 page17 roots17 0 17=true := by decide +kernel

theorem book17 : Book 17 page17 :=
  success (check_zone zone17p0) (by norm_num)
    (none 17)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book17
