import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page101 : ℕ := 0xac38237a414316988e16c8004a222800c06e5edce2e69a29ae3686e3d008a04e90d082e9212188a34a1c003919949e0a61b06da1b8f4022813a43420ba48486228d287000e46652782986c1ab0e08de9050c5a62385b20012888a00301b97b738b9a68a6b8
def roots101 : Roots := [(61, 59)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone101p0 : sweep 101 page101 roots101 0 101=true := by decide +kernel

theorem book101 : Book 101 page101 :=
  success (check_zone zone101p0) (by norm_num)
    (more (r:=61) (t:=59) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 101))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book101
