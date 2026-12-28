import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got542874 : cover rest 457126 542874 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got543084 : cover rest 457126 543084 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got543294 : cover rest 457126 543294 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got543504 : cover rest 457126 543504 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got543714 : cover rest 457126 543714 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got543924 : cover rest 457126 543924 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got544134 : cover rest 457126 544134 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got544344 : cover rest 457126 544344 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got544554 : cover rest 457126 544554 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got544764 : cover rest 457126 544764 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got544974 : cover rest 457126 544974 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got545184 : cover rest 457126 545184 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got545394 : cover rest 457126 545394 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got545604 : cover rest 457126 545604 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got545814 : cover rest 457126 545814 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got546024 : cover rest 457126 546024 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got546234 : cover rest 457126 546234 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got546444 : cover rest 457126 546444 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got546654 : cover rest 457126 546654 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got546864 : cover rest 457126 546864 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got547074 : cover rest 457126 547074 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got547284 : cover rest 457126 547284 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got547494 : cover rest 457126 547494 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got547704 : cover rest 457126 547704 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got547914 : cover rest 457126 547914 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got548124 : cover rest 457126 548124 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got548334 : cover rest 457126 548334 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got548544 : cover rest 457126 548544 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got548754 : cover rest 457126 548754 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got548964 : cover rest 457126 548964 110=true := by decide +kernel

theorem chunk542874 : Safe 542874 6200 :=
  (union (l:=542874) (n:=3150) (j:=546024) (t:=3050) (union (l:=542874) (n:=1470) (j:=544344) (t:=1680) (union (l:=542874) (n:=630) (j:=543504) (t:=840) (union (l:=542874) (n:=210) (j:=543084) (t:=420) (window (cap:=457126) (l:=542874) (n:=210) clean got542874)
    (union (l:=543084) (n:=210) (j:=543294) (t:=210) (window (cap:=457126) (l:=543084) (n:=210) clean got543084)
    (window (cap:=457126) (l:=543294) (n:=210) clean got543294) (by decide)) (by decide))
    (union (l:=543504) (n:=420) (j:=543924) (t:=420) (union (l:=543504) (n:=210) (j:=543714) (t:=210) (window (cap:=457126) (l:=543504) (n:=210) clean got543504)
    (window (cap:=457126) (l:=543714) (n:=210) clean got543714) (by decide))
    (union (l:=543924) (n:=210) (j:=544134) (t:=210) (window (cap:=457126) (l:=543924) (n:=210) clean got543924)
    (window (cap:=457126) (l:=544134) (n:=210) clean got544134) (by decide)) (by decide)) (by decide))
    (union (l:=544344) (n:=840) (j:=545184) (t:=840) (union (l:=544344) (n:=420) (j:=544764) (t:=420) (union (l:=544344) (n:=210) (j:=544554) (t:=210) (window (cap:=457126) (l:=544344) (n:=210) clean got544344)
    (window (cap:=457126) (l:=544554) (n:=210) clean got544554) (by decide))
    (union (l:=544764) (n:=210) (j:=544974) (t:=210) (window (cap:=457126) (l:=544764) (n:=210) clean got544764)
    (window (cap:=457126) (l:=544974) (n:=210) clean got544974) (by decide)) (by decide))
    (union (l:=545184) (n:=420) (j:=545604) (t:=420) (union (l:=545184) (n:=210) (j:=545394) (t:=210) (window (cap:=457126) (l:=545184) (n:=210) clean got545184)
    (window (cap:=457126) (l:=545394) (n:=210) clean got545394) (by decide))
    (union (l:=545604) (n:=210) (j:=545814) (t:=210) (window (cap:=457126) (l:=545604) (n:=210) clean got545604)
    (window (cap:=457126) (l:=545814) (n:=210) clean got545814) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=546024) (n:=1470) (j:=547494) (t:=1580) (union (l:=546024) (n:=630) (j:=546654) (t:=840) (union (l:=546024) (n:=210) (j:=546234) (t:=420) (window (cap:=457126) (l:=546024) (n:=210) clean got546024)
    (union (l:=546234) (n:=210) (j:=546444) (t:=210) (window (cap:=457126) (l:=546234) (n:=210) clean got546234)
    (window (cap:=457126) (l:=546444) (n:=210) clean got546444) (by decide)) (by decide))
    (union (l:=546654) (n:=420) (j:=547074) (t:=420) (union (l:=546654) (n:=210) (j:=546864) (t:=210) (window (cap:=457126) (l:=546654) (n:=210) clean got546654)
    (window (cap:=457126) (l:=546864) (n:=210) clean got546864) (by decide))
    (union (l:=547074) (n:=210) (j:=547284) (t:=210) (window (cap:=457126) (l:=547074) (n:=210) clean got547074)
    (window (cap:=457126) (l:=547284) (n:=210) clean got547284) (by decide)) (by decide)) (by decide))
    (union (l:=547494) (n:=840) (j:=548334) (t:=740) (union (l:=547494) (n:=420) (j:=547914) (t:=420) (union (l:=547494) (n:=210) (j:=547704) (t:=210) (window (cap:=457126) (l:=547494) (n:=210) clean got547494)
    (window (cap:=457126) (l:=547704) (n:=210) clean got547704) (by decide))
    (union (l:=547914) (n:=210) (j:=548124) (t:=210) (window (cap:=457126) (l:=547914) (n:=210) clean got547914)
    (window (cap:=457126) (l:=548124) (n:=210) clean got548124) (by decide)) (by decide))
    (union (l:=548334) (n:=420) (j:=548754) (t:=320) (union (l:=548334) (n:=210) (j:=548544) (t:=210) (window (cap:=457126) (l:=548334) (n:=210) clean got548334)
    (window (cap:=457126) (l:=548544) (n:=210) clean got548544) (by decide))
    (union (l:=548754) (n:=210) (j:=548964) (t:=110) (window (cap:=457126) (l:=548754) (n:=210) clean got548754)
    (window (cap:=457126) (l:=548964) (n:=110) clean got548964) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk542874
