import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page251 : ℕ := 0x1ac34a04059c3a626870d984423e425640ca509c348233d5c4258c380da06062233444828362a0a1ad2cb9c290067e8c406b0050251e155c007604611dd8b86b0d28101670e989a1c3661108f9095903294270d208cf57109630e0368181888cd1120a0d8a8286b4b2e70a4019fa3101ac01409478557001d811847762e1ac34a04059c3a626870d984423e425640ca509c348233d5c4258c380da06062233444828362a0a1ad2cb9c290067e8c406b0050251e155c007604611dd8b86b0d28101670e989a1c3661108f9095903294270d208cf57109630e0368181888cd1120a0d8a8286b4b2e70a4019fa3101ac01409478557001d811847762e
def roots251 : Roots := [(229, 43)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone251p0 : sweep 251 page251 roots251 0 50=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone251p1 : sweep 251 page251 roots251 50 50=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone251p2 : sweep 251 page251 roots251 100 50=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone251p3 : sweep 251 page251 roots251 150 50=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone251p4 : sweep 251 page251 roots251 200 51=true := by decide +kernel

theorem book251 : Book 251 page251 :=
  success (combine (k:=251) (combine (k:=100) (check_zone zone251p0) (check_zone zone251p1) (by decide) (by decide)) (combine (k:=151) (check_zone zone251p2) (combine (k:=101) (check_zone zone251p3) (check_zone zone251p4) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=229) (t:=43) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 251))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book251
