import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page167 : ℕ := 0x56cf77b07636e058201c61000813c7017122593111d08247906b326183640b10748b05e67448ca0335095b3ddec1d8db816080718400204f1c05c48964c44742091e41acc9860d902c41d22c1799d123280cd42880c714044a4e12974141410b2d0802d51aaeac44a13054068609c0ab2818c84336e03250f8a233480362031c501129384a5d0505042cb4200b546abab11284c1501a182702aca063210cdb80c943e288cd200d
def roots167 : Roots := [(43, 146)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone167p0 : sweep 167 page167 roots167 0 83=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone167p1 : sweep 167 page167 roots167 83 84=true := by decide +kernel

theorem book167 : Book 167 page167 :=
  success (combine (k:=167) (check_zone zone167p0) (check_zone zone167p1) (by decide) (by decide)) (by norm_num)
    (more (r:=43) (t:=146) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 167))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book167
