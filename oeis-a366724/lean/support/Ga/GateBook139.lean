import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page139 : ℕ := 0x32864d3830fcce1809900846150a948045cba2bc3132c0e0920a23217de590e00bb074654fc2002e2a31415005f017a9a5cb99225a8b01696334d01000c632424408d80aa1932864d3830fcce1809900846150a948045cba2bc3132c0e0920a23217de590e00bb074654fc2002e2a31415005f017a9a5cb99225a8b01696334d01000c632424408d80aa19
def roots139 : Roots := [(18, 14)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone139p0 : sweep 139 page139 roots139 0 69=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone139p1 : sweep 139 page139 roots139 69 70=true := by decide +kernel

theorem book139 : Book 139 page139 :=
  success (combine (k:=139) (check_zone zone139p0) (check_zone zone139p1) (by decide) (by decide)) (by norm_num)
    (more (r:=18) (t:=14) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 139))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book139
