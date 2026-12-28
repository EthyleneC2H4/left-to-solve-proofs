import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page163 : ℕ := 0x4800211024a811150100040b20118108809428438081404911005504132000124407040028410230202480004000a006001430cc0090604180201c2240002002000083002050740b520800000380e4a09060920001000280180050c33002418106008070890000800800020c008141d02d482000000e0392824192000844092a044540400102c804604220250a10e02050124440154104c800049101c1000a10408c08
def roots163 : Roots := [(0, 19), (14, 103), (150, 40)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone163p0 : sweep 163 page163 roots163 0 81=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone163p1 : sweep 163 page163 roots163 81 82=true := by decide +kernel

theorem book163 : Book 163 page163 :=
  success (combine (k:=163) (check_zone zone163p0) (check_zone zone163p1) (by decide) (by decide)) (by norm_num)
    (more (r:=0) (t:=19) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=14) (t:=103) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=150) (t:=40) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 163))))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book163
