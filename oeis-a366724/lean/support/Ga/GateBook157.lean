import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page157 : ℕ := 0x81d180ca0d450961414906645e10c057181e993813c23138442d81587296719de484c69186c1430a05cb86683690a188858c120a869004e01b4bd9e8802318f74418341039a28045608112914ca5a81d180ca0d450961414906645e10c057181e993813c23138442d81587296719de484c69186c1430a05cb86683690a188858c120a869004e01b4bd9e8802318f74418341039a28045608112914ca5a
def roots157 : Roots := [(39, 69)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone157p0 : sweep 157 page157 roots157 0 78=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone157p1 : sweep 157 page157 roots157 78 79=true := by decide +kernel

theorem book157 : Book 157 page157 :=
  success (combine (k:=157) (check_zone zone157p0) (check_zone zone157p1) (by decide) (by decide)) (by norm_num)
    (more (r:=39) (t:=69) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 157))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book157
