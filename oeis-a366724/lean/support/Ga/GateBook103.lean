import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page103 : ℕ := 0xa2131108470002e00001e520348200c406208400282d480922a28006001708040108221212ca020506941181000011120800548a0018005c2010042088484b2808141a504604000044482001502884c44211c000b8000079480d208031018821000a0b520248a
def roots103 : Roots := [(21, 19), (90, 24), (96, 59)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone103p0 : sweep 103 page103 roots103 0 103=true := by decide +kernel

theorem book103 : Book 103 page103 :=
  success (check_zone zone103p0) (by norm_num)
    (more (r:=21) (t:=19) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=90) (t:=24) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=96) (t:=59) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 103))))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book103
