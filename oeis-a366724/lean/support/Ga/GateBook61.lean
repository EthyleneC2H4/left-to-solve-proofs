import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page61 : ℕ := 0x1da804de6251d82142c5ad42280df788c623173356010681809494d99de991da804de6251d82142c5ad42280df788c623173356010681809494d99de99
def roots61 : Roots := [(22, 40)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone61p0 : sweep 61 page61 roots61 0 61=true := by decide +kernel

theorem book61 : Book 61 page61 :=
  success (check_zone zone61p0) (by norm_num)
    (more (r:=22) (t:=40) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 61))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book61
