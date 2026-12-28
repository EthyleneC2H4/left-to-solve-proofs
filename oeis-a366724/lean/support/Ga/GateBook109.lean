import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page109 : ℕ := 0xe9fd4df6feaf71fe3f9b2b6bffdf6efcc6f7f79df9bbeee0d8ac77ba7f537dbfabdc7f8fe6cadafff7dbbf31bdfde77e6efbb8362b1dee9fd4df6feaf71fe3f9b2b6bffdf6efcc6f7f79df9bbeee0d8ac77ba7f537dbfabdc7f8fe6cadafff7dbbf31bdfde77e6efbb8362b1de
def roots109 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone109p0 : sweep 109 page109 roots109 0 109=true := by decide +kernel

theorem book109 : Book 109 page109 :=
  success (check_zone zone109p0) (by norm_num)
    (none 109)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book109
