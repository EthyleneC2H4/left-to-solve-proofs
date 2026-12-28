import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page179 : ℕ := 0xc8ce8f93c869c014682b09f17001881096e1ddc588449ec72c3441ca5b767133e40925498a180bc1c41251381b233a3e4f21a70051a0ac27c5c00620425b87771621127b1cb0d107296dd9c4cf9024952628602f07104944e06b088c6618e012109025dc1f440f4adbe91706d456e09e1b2e6e25a360185750d1b3ac0193093582cc61284153ec223198638048424097707d103d2b6fa45c1b515b82786cb9b8968d80615d4346ceb0064c24d60b3184a1054f
def roots179 : Roots := [(113, 155)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone179p0 : sweep 179 page179 roots179 0 59=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone179p1 : sweep 179 page179 roots179 59 60=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone179p2 : sweep 179 page179 roots179 119 60=true := by decide +kernel

theorem book179 : Book 179 page179 :=
  success (combine (k:=179) (check_zone zone179p0) (combine (k:=120) (check_zone zone179p1) (check_zone zone179p2) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=113) (t:=155) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 179))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book179
