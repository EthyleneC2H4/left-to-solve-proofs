import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page107 : ℕ := 0x28d5c74236750606441b066c170ac2d532dc1b024ada5c203c0530a3571d08d9d41819106c19b05c2b0b54cb706c092b697080f014c28d5c74236750606441b066c170ac2d532dc1b024ada5c203c0530a3571d08d9d41819106c19b05c2b0b54cb706c092b697080f014c
def roots107 : Roots := [(100, 73)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone107p0 : sweep 107 page107 roots107 0 107=true := by decide +kernel

theorem book107 : Book 107 page107 :=
  success (check_zone zone107p0) (by norm_num)
    (more (r:=100) (t:=73) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 107))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book107
