import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page41 : ℕ := 0x1d000001a792100091aeb9040038c308d20001301002834c2b422c50100394020c52913c8943208819
def roots41 : Roots := [(0, 36), (13, 24), (29, 21)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone41p0 : sweep 41 page41 roots41 0 41=true := by decide +kernel

theorem book41 : Book 41 page41 :=
  success (check_zone zone41p0) (by norm_num)
    (more (r:=0) (t:=36) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=13) (t:=24) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=29) (t:=21) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 41))))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book41
