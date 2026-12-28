import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got792480 : cover rest 207520 792480 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got792942 : cover rest 207520 792942 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got793404 : cover rest 207520 793404 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got793866 : cover rest 207520 793866 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got794328 : cover rest 207520 794328 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got794790 : cover rest 207520 794790 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got795252 : cover rest 207520 795252 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got795714 : cover rest 207520 795714 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got796176 : cover rest 207520 796176 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got796638 : cover rest 207520 796638 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got797100 : cover rest 207520 797100 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got797562 : cover rest 207520 797562 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got798024 : cover rest 207520 798024 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got798486 : cover rest 207520 798486 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got798948 : cover rest 207520 798948 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got799410 : cover rest 207520 799410 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got799872 : cover rest 207520 799872 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got800334 : cover rest 207520 800334 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got800796 : cover rest 207520 800796 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got801258 : cover rest 207520 801258 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got801720 : cover rest 207520 801720 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got802182 : cover rest 207520 802182 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got802644 : cover rest 207520 802644 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got803106 : cover rest 207520 803106 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got803568 : cover rest 207520 803568 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got804030 : cover rest 207520 804030 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got804492 : cover rest 207520 804492 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got804954 : cover rest 207520 804954 462=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got805416 : cover rest 207520 805416 74=true := by decide +kernel

theorem chunk792480 : Safe 792480 13010 :=
  (union (l:=792480) (n:=6468) (j:=798948) (t:=6542) (union (l:=792480) (n:=3234) (j:=795714) (t:=3234) (union (l:=792480) (n:=1386) (j:=793866) (t:=1848) (union (l:=792480) (n:=462) (j:=792942) (t:=924) (window (cap:=207520) (l:=792480) (n:=462) clean got792480)
    (union (l:=792942) (n:=462) (j:=793404) (t:=462) (window (cap:=207520) (l:=792942) (n:=462) clean got792942)
    (window (cap:=207520) (l:=793404) (n:=462) clean got793404) (by decide)) (by decide))
    (union (l:=793866) (n:=924) (j:=794790) (t:=924) (union (l:=793866) (n:=462) (j:=794328) (t:=462) (window (cap:=207520) (l:=793866) (n:=462) clean got793866)
    (window (cap:=207520) (l:=794328) (n:=462) clean got794328) (by decide))
    (union (l:=794790) (n:=462) (j:=795252) (t:=462) (window (cap:=207520) (l:=794790) (n:=462) clean got794790)
    (window (cap:=207520) (l:=795252) (n:=462) clean got795252) (by decide)) (by decide)) (by decide))
    (union (l:=795714) (n:=1386) (j:=797100) (t:=1848) (union (l:=795714) (n:=462) (j:=796176) (t:=924) (window (cap:=207520) (l:=795714) (n:=462) clean got795714)
    (union (l:=796176) (n:=462) (j:=796638) (t:=462) (window (cap:=207520) (l:=796176) (n:=462) clean got796176)
    (window (cap:=207520) (l:=796638) (n:=462) clean got796638) (by decide)) (by decide))
    (union (l:=797100) (n:=924) (j:=798024) (t:=924) (union (l:=797100) (n:=462) (j:=797562) (t:=462) (window (cap:=207520) (l:=797100) (n:=462) clean got797100)
    (window (cap:=207520) (l:=797562) (n:=462) clean got797562) (by decide))
    (union (l:=798024) (n:=462) (j:=798486) (t:=462) (window (cap:=207520) (l:=798024) (n:=462) clean got798024)
    (window (cap:=207520) (l:=798486) (n:=462) clean got798486) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=798948) (n:=3234) (j:=802182) (t:=3308) (union (l:=798948) (n:=1386) (j:=800334) (t:=1848) (union (l:=798948) (n:=462) (j:=799410) (t:=924) (window (cap:=207520) (l:=798948) (n:=462) clean got798948)
    (union (l:=799410) (n:=462) (j:=799872) (t:=462) (window (cap:=207520) (l:=799410) (n:=462) clean got799410)
    (window (cap:=207520) (l:=799872) (n:=462) clean got799872) (by decide)) (by decide))
    (union (l:=800334) (n:=924) (j:=801258) (t:=924) (union (l:=800334) (n:=462) (j:=800796) (t:=462) (window (cap:=207520) (l:=800334) (n:=462) clean got800334)
    (window (cap:=207520) (l:=800796) (n:=462) clean got800796) (by decide))
    (union (l:=801258) (n:=462) (j:=801720) (t:=462) (window (cap:=207520) (l:=801258) (n:=462) clean got801258)
    (window (cap:=207520) (l:=801720) (n:=462) clean got801720) (by decide)) (by decide)) (by decide))
    (union (l:=802182) (n:=1848) (j:=804030) (t:=1460) (union (l:=802182) (n:=924) (j:=803106) (t:=924) (union (l:=802182) (n:=462) (j:=802644) (t:=462) (window (cap:=207520) (l:=802182) (n:=462) clean got802182)
    (window (cap:=207520) (l:=802644) (n:=462) clean got802644) (by decide))
    (union (l:=803106) (n:=462) (j:=803568) (t:=462) (window (cap:=207520) (l:=803106) (n:=462) clean got803106)
    (window (cap:=207520) (l:=803568) (n:=462) clean got803568) (by decide)) (by decide))
    (union (l:=804030) (n:=924) (j:=804954) (t:=536) (union (l:=804030) (n:=462) (j:=804492) (t:=462) (window (cap:=207520) (l:=804030) (n:=462) clean got804030)
    (window (cap:=207520) (l:=804492) (n:=462) clean got804492) (by decide))
    (union (l:=804954) (n:=462) (j:=805416) (t:=74) (window (cap:=207520) (l:=804954) (n:=462) clean got804954)
    (window (cap:=207520) (l:=805416) (n:=74) clean got805416) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk792480
