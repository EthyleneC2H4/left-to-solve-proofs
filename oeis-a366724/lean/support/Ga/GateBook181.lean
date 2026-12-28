import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page181 : ℕ := 0xac8d2b2a82629c804517a043b0a151a02b896247792b595914c4c5322ea92c05b09f363667264090380c4a6819c24261129ac70a00c5f548865de9db8240bf59286e8260aa8a9270808627000e609d0091f20099a550fd106dd3bac8d2b2a82629c804517a043b0a151a02b896247792b595914c4c5322ea92c05b09f363667264090380c4a6819c24261129ac70a00c5f548865de9db8240bf59286e8260aa8a9270808627000e609d0091f20099a550fd106dd3b
def roots181 : Roots := [(124, 72)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone181p0 : sweep 181 page181 roots181 0 60=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone181p1 : sweep 181 page181 roots181 60 60=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone181p2 : sweep 181 page181 roots181 120 61=true := by decide +kernel

theorem book181 : Book 181 page181 :=
  success (combine (k:=181) (check_zone zone181p0) (combine (k:=121) (check_zone zone181p1) (check_zone zone181p2) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=124) (t:=72) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 181))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book181
