import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got505674 : cover rest 494326 505674 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got505868 : cover rest 494326 505868 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got506062 : cover rest 494326 506062 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got506256 : cover rest 494326 506256 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got506450 : cover rest 494326 506450 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got506644 : cover rest 494326 506644 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got506838 : cover rest 494326 506838 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got507032 : cover rest 494326 507032 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got507226 : cover rest 494326 507226 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got507420 : cover rest 494326 507420 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got507614 : cover rest 494326 507614 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got507808 : cover rest 494326 507808 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got508002 : cover rest 494326 508002 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got508196 : cover rest 494326 508196 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got508390 : cover rest 494326 508390 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got508584 : cover rest 494326 508584 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got508778 : cover rest 494326 508778 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got508972 : cover rest 494326 508972 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got509166 : cover rest 494326 509166 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got509360 : cover rest 494326 509360 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got509554 : cover rest 494326 509554 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got509748 : cover rest 494326 509748 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got509942 : cover rest 494326 509942 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got510136 : cover rest 494326 510136 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got510330 : cover rest 494326 510330 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got510524 : cover rest 494326 510524 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got510718 : cover rest 494326 510718 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got510912 : cover rest 494326 510912 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got511106 : cover rest 494326 511106 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got511300 : cover rest 494326 511300 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got511494 : cover rest 494326 511494 194=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got511688 : cover rest 494326 511688 186=true := by decide +kernel

theorem chunk505674 : Safe 505674 6200 :=
  (union (l:=505674) (n:=3104) (j:=508778) (t:=3096) (union (l:=505674) (n:=1552) (j:=507226) (t:=1552) (union (l:=505674) (n:=776) (j:=506450) (t:=776) (union (l:=505674) (n:=388) (j:=506062) (t:=388) (union (l:=505674) (n:=194) (j:=505868) (t:=194) (window (cap:=494326) (l:=505674) (n:=194) clean got505674)
    (window (cap:=494326) (l:=505868) (n:=194) clean got505868) (by decide))
    (union (l:=506062) (n:=194) (j:=506256) (t:=194) (window (cap:=494326) (l:=506062) (n:=194) clean got506062)
    (window (cap:=494326) (l:=506256) (n:=194) clean got506256) (by decide)) (by decide))
    (union (l:=506450) (n:=388) (j:=506838) (t:=388) (union (l:=506450) (n:=194) (j:=506644) (t:=194) (window (cap:=494326) (l:=506450) (n:=194) clean got506450)
    (window (cap:=494326) (l:=506644) (n:=194) clean got506644) (by decide))
    (union (l:=506838) (n:=194) (j:=507032) (t:=194) (window (cap:=494326) (l:=506838) (n:=194) clean got506838)
    (window (cap:=494326) (l:=507032) (n:=194) clean got507032) (by decide)) (by decide)) (by decide))
    (union (l:=507226) (n:=776) (j:=508002) (t:=776) (union (l:=507226) (n:=388) (j:=507614) (t:=388) (union (l:=507226) (n:=194) (j:=507420) (t:=194) (window (cap:=494326) (l:=507226) (n:=194) clean got507226)
    (window (cap:=494326) (l:=507420) (n:=194) clean got507420) (by decide))
    (union (l:=507614) (n:=194) (j:=507808) (t:=194) (window (cap:=494326) (l:=507614) (n:=194) clean got507614)
    (window (cap:=494326) (l:=507808) (n:=194) clean got507808) (by decide)) (by decide))
    (union (l:=508002) (n:=388) (j:=508390) (t:=388) (union (l:=508002) (n:=194) (j:=508196) (t:=194) (window (cap:=494326) (l:=508002) (n:=194) clean got508002)
    (window (cap:=494326) (l:=508196) (n:=194) clean got508196) (by decide))
    (union (l:=508390) (n:=194) (j:=508584) (t:=194) (window (cap:=494326) (l:=508390) (n:=194) clean got508390)
    (window (cap:=494326) (l:=508584) (n:=194) clean got508584) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=508778) (n:=1552) (j:=510330) (t:=1544) (union (l:=508778) (n:=776) (j:=509554) (t:=776) (union (l:=508778) (n:=388) (j:=509166) (t:=388) (union (l:=508778) (n:=194) (j:=508972) (t:=194) (window (cap:=494326) (l:=508778) (n:=194) clean got508778)
    (window (cap:=494326) (l:=508972) (n:=194) clean got508972) (by decide))
    (union (l:=509166) (n:=194) (j:=509360) (t:=194) (window (cap:=494326) (l:=509166) (n:=194) clean got509166)
    (window (cap:=494326) (l:=509360) (n:=194) clean got509360) (by decide)) (by decide))
    (union (l:=509554) (n:=388) (j:=509942) (t:=388) (union (l:=509554) (n:=194) (j:=509748) (t:=194) (window (cap:=494326) (l:=509554) (n:=194) clean got509554)
    (window (cap:=494326) (l:=509748) (n:=194) clean got509748) (by decide))
    (union (l:=509942) (n:=194) (j:=510136) (t:=194) (window (cap:=494326) (l:=509942) (n:=194) clean got509942)
    (window (cap:=494326) (l:=510136) (n:=194) clean got510136) (by decide)) (by decide)) (by decide))
    (union (l:=510330) (n:=776) (j:=511106) (t:=768) (union (l:=510330) (n:=388) (j:=510718) (t:=388) (union (l:=510330) (n:=194) (j:=510524) (t:=194) (window (cap:=494326) (l:=510330) (n:=194) clean got510330)
    (window (cap:=494326) (l:=510524) (n:=194) clean got510524) (by decide))
    (union (l:=510718) (n:=194) (j:=510912) (t:=194) (window (cap:=494326) (l:=510718) (n:=194) clean got510718)
    (window (cap:=494326) (l:=510912) (n:=194) clean got510912) (by decide)) (by decide))
    (union (l:=511106) (n:=388) (j:=511494) (t:=380) (union (l:=511106) (n:=194) (j:=511300) (t:=194) (window (cap:=494326) (l:=511106) (n:=194) clean got511106)
    (window (cap:=494326) (l:=511300) (n:=194) clean got511300) (by decide))
    (union (l:=511494) (n:=194) (j:=511688) (t:=186) (window (cap:=494326) (l:=511494) (n:=194) clean got511494)
    (window (cap:=494326) (l:=511688) (n:=186) clean got511688) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk505674
