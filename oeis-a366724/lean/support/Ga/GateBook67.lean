import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page67 : ℕ := 0x2aa9324300542a4600c32875ba4025243424234a4d291c91d1de6540191c41441860908d2934a472474779950064710510618aaa4c90c0150a918030ca1d6e9009490d
def roots67 : Roots := [(2, 1)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone67p0 : sweep 67 page67 roots67 0 67=true := by decide +kernel

theorem book67 : Book 67 page67 :=
  success (check_zone zone67p0) (by norm_num)
    (more (r:=2) (t:=1) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 67))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book67
