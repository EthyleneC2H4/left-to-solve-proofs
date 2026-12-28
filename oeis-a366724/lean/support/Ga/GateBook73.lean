import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page73 : ℕ := 0x3796009345722cb04d1de748e4b808113d8b0de58024d15c8b2c134779d2392e02044f62c3796009345722cb04d1de748e4b808113d8b0de58024d15c8b2c134779d2392e02044f62c
def roots73 : Roots := [(31, 2)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone73p0 : sweep 73 page73 roots73 0 73=true := by decide +kernel

theorem book73 : Book 73 page73 :=
  success (check_zone zone73p0) (by norm_num)
    (more (r:=31) (t:=2) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 73))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book73
