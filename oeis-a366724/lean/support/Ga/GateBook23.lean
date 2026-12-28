import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page23 : ℕ := 0x1200a42488605d04107401417410019005048029092218
def roots23 : Roots := [(8, 11), (17, 7), (22, 4)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone23p0 : sweep 23 page23 roots23 0 23=true := by decide +kernel

theorem book23 : Book 23 page23 :=
  success (check_zone zone23p0) (by norm_num)
    (more (r:=8) (t:=11) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=17) (t:=7) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=22) (t:=4) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 23))))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book23
