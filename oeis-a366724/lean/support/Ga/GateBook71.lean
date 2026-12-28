import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page71 : ℕ := 0xb075f056a3e7735defa7df8b7f592c4ae27ec1d7c15a8f9dcd77be9f7e2dfd64b12b89fb075f056a3e7735defa7df8b7f592c4ae27ec1d7c15a8f9dcd77be9f7e2dfd64b12b89f
def roots71 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone71p0 : sweep 71 page71 roots71 0 71=true := by decide +kernel

theorem book71 : Book 71 page71 :=
  success (check_zone zone71p0) (by norm_num)
    (none 71)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book71
