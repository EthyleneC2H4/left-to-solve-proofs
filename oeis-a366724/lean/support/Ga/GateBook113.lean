import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page113 : ℕ := 0xbcb96e7ba50e2fc0f1e76c4fdf5fffed6ed1c7ffe63f899b01dfe4db2f2e5b9ee9438bf03c79db13f7d7fffb5bb471fff98fe266c077f936cbcb96e7ba50e2fc0f1e76c4fdf5fffed6ed1c7ffe63f899b01dfe4db2f2e5b9ee9438bf03c79db13f7d7fffb5bb471fff98fe266c077f936c
def roots113 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone113p0 : sweep 113 page113 roots113 0 113=true := by decide +kernel

theorem book113 : Book 113 page113 :=
  success (check_zone zone113p0) (by norm_num)
    (none 113)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book113
