import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got378683 : cover rest 385646 378683 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got378931 : cover rest 385646 378931 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got379179 : cover rest 385646 379179 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got379427 : cover rest 385646 379427 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got379675 : cover rest 385646 379675 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got379923 : cover rest 385646 379923 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got380171 : cover rest 385646 380171 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got380419 : cover rest 385646 380419 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got380667 : cover rest 385646 380667 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got380915 : cover rest 385646 380915 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got381163 : cover rest 385646 381163 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got381411 : cover rest 385646 381411 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got381659 : cover rest 385646 381659 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got381907 : cover rest 385646 381907 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got382155 : cover rest 385646 382155 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got382403 : cover rest 385646 382403 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got382651 : cover rest 385646 382651 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got382899 : cover rest 385646 382899 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got383147 : cover rest 385646 383147 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got383395 : cover rest 385646 383395 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got383643 : cover rest 385646 383643 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got383891 : cover rest 385646 383891 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got384139 : cover rest 385646 384139 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got384387 : cover rest 385646 384387 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got384635 : cover rest 385646 384635 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got384883 : cover rest 385646 384883 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got385131 : cover rest 385646 385131 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got385379 : cover rest 385646 385379 248=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got385627 : cover rest 385646 385627 20=true := by decide +kernel

theorem chunk378683 : Safe 378683 6964 :=
  (union (l:=378683) (n:=3472) (j:=382155) (t:=3492) (union (l:=378683) (n:=1736) (j:=380419) (t:=1736) (union (l:=378683) (n:=744) (j:=379427) (t:=992) (union (l:=378683) (n:=248) (j:=378931) (t:=496) (window (cap:=385646) (l:=378683) (n:=248) clean got378683)
    (union (l:=378931) (n:=248) (j:=379179) (t:=248) (window (cap:=385646) (l:=378931) (n:=248) clean got378931)
    (window (cap:=385646) (l:=379179) (n:=248) clean got379179) (by decide)) (by decide))
    (union (l:=379427) (n:=496) (j:=379923) (t:=496) (union (l:=379427) (n:=248) (j:=379675) (t:=248) (window (cap:=385646) (l:=379427) (n:=248) clean got379427)
    (window (cap:=385646) (l:=379675) (n:=248) clean got379675) (by decide))
    (union (l:=379923) (n:=248) (j:=380171) (t:=248) (window (cap:=385646) (l:=379923) (n:=248) clean got379923)
    (window (cap:=385646) (l:=380171) (n:=248) clean got380171) (by decide)) (by decide)) (by decide))
    (union (l:=380419) (n:=744) (j:=381163) (t:=992) (union (l:=380419) (n:=248) (j:=380667) (t:=496) (window (cap:=385646) (l:=380419) (n:=248) clean got380419)
    (union (l:=380667) (n:=248) (j:=380915) (t:=248) (window (cap:=385646) (l:=380667) (n:=248) clean got380667)
    (window (cap:=385646) (l:=380915) (n:=248) clean got380915) (by decide)) (by decide))
    (union (l:=381163) (n:=496) (j:=381659) (t:=496) (union (l:=381163) (n:=248) (j:=381411) (t:=248) (window (cap:=385646) (l:=381163) (n:=248) clean got381163)
    (window (cap:=385646) (l:=381411) (n:=248) clean got381411) (by decide))
    (union (l:=381659) (n:=248) (j:=381907) (t:=248) (window (cap:=385646) (l:=381659) (n:=248) clean got381659)
    (window (cap:=385646) (l:=381907) (n:=248) clean got381907) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=382155) (n:=1736) (j:=383891) (t:=1756) (union (l:=382155) (n:=744) (j:=382899) (t:=992) (union (l:=382155) (n:=248) (j:=382403) (t:=496) (window (cap:=385646) (l:=382155) (n:=248) clean got382155)
    (union (l:=382403) (n:=248) (j:=382651) (t:=248) (window (cap:=385646) (l:=382403) (n:=248) clean got382403)
    (window (cap:=385646) (l:=382651) (n:=248) clean got382651) (by decide)) (by decide))
    (union (l:=382899) (n:=496) (j:=383395) (t:=496) (union (l:=382899) (n:=248) (j:=383147) (t:=248) (window (cap:=385646) (l:=382899) (n:=248) clean got382899)
    (window (cap:=385646) (l:=383147) (n:=248) clean got383147) (by decide))
    (union (l:=383395) (n:=248) (j:=383643) (t:=248) (window (cap:=385646) (l:=383395) (n:=248) clean got383395)
    (window (cap:=385646) (l:=383643) (n:=248) clean got383643) (by decide)) (by decide)) (by decide))
    (union (l:=383891) (n:=992) (j:=384883) (t:=764) (union (l:=383891) (n:=496) (j:=384387) (t:=496) (union (l:=383891) (n:=248) (j:=384139) (t:=248) (window (cap:=385646) (l:=383891) (n:=248) clean got383891)
    (window (cap:=385646) (l:=384139) (n:=248) clean got384139) (by decide))
    (union (l:=384387) (n:=248) (j:=384635) (t:=248) (window (cap:=385646) (l:=384387) (n:=248) clean got384387)
    (window (cap:=385646) (l:=384635) (n:=248) clean got384635) (by decide)) (by decide))
    (union (l:=384883) (n:=496) (j:=385379) (t:=268) (union (l:=384883) (n:=248) (j:=385131) (t:=248) (window (cap:=385646) (l:=384883) (n:=248) clean got384883)
    (window (cap:=385646) (l:=385131) (n:=248) clean got385131) (by decide))
    (union (l:=385379) (n:=248) (j:=385627) (t:=20) (window (cap:=385646) (l:=385379) (n:=248) clean got385379)
    (window (cap:=385646) (l:=385627) (n:=20) clean got385627) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk378683
