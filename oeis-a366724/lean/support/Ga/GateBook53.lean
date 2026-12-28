import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page53 : ℕ := 0xa9da7a431ae3a4ba4a105d9d4d14f20bf497aa06298d9c2fd40c9a9da7a431ae3a4ba4a105d9d4d14f20bf497aa06298d9c2fd40c9
def roots53 : Roots := [(37, 17)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone53p0 : sweep 53 page53 roots53 0 53=true := by decide +kernel

theorem book53 : Book 53 page53 :=
  success (check_zone zone53p0) (by norm_num)
    (more (r:=37) (t:=17) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 53))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book53
