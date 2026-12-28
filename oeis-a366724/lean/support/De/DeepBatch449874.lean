import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got449874 : cover rest 456073 449874 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got450084 : cover rest 456073 450084 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got450294 : cover rest 456073 450294 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got450504 : cover rest 456073 450504 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got450714 : cover rest 456073 450714 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got450924 : cover rest 456073 450924 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got451134 : cover rest 456073 451134 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got451344 : cover rest 456073 451344 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got451554 : cover rest 456073 451554 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got451764 : cover rest 456073 451764 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got451974 : cover rest 456073 451974 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got452184 : cover rest 456073 452184 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got452394 : cover rest 456073 452394 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got452604 : cover rest 456073 452604 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got452814 : cover rest 456073 452814 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got453024 : cover rest 456073 453024 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got453234 : cover rest 456073 453234 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got453444 : cover rest 456073 453444 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got453654 : cover rest 456073 453654 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got453864 : cover rest 456073 453864 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got454074 : cover rest 456073 454074 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got454284 : cover rest 456073 454284 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got454494 : cover rest 456073 454494 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got454704 : cover rest 456073 454704 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got454914 : cover rest 456073 454914 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got455124 : cover rest 456073 455124 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got455334 : cover rest 456073 455334 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got455544 : cover rest 456073 455544 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got455754 : cover rest 456073 455754 210=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got455964 : cover rest 456073 455964 110=true := by decide +kernel

theorem chunk449874 : Safe 449874 6200 :=
  (union (l:=449874) (n:=3150) (j:=453024) (t:=3050) (union (l:=449874) (n:=1470) (j:=451344) (t:=1680) (union (l:=449874) (n:=630) (j:=450504) (t:=840) (union (l:=449874) (n:=210) (j:=450084) (t:=420) (window (cap:=456073) (l:=449874) (n:=210) clean got449874)
    (union (l:=450084) (n:=210) (j:=450294) (t:=210) (window (cap:=456073) (l:=450084) (n:=210) clean got450084)
    (window (cap:=456073) (l:=450294) (n:=210) clean got450294) (by decide)) (by decide))
    (union (l:=450504) (n:=420) (j:=450924) (t:=420) (union (l:=450504) (n:=210) (j:=450714) (t:=210) (window (cap:=456073) (l:=450504) (n:=210) clean got450504)
    (window (cap:=456073) (l:=450714) (n:=210) clean got450714) (by decide))
    (union (l:=450924) (n:=210) (j:=451134) (t:=210) (window (cap:=456073) (l:=450924) (n:=210) clean got450924)
    (window (cap:=456073) (l:=451134) (n:=210) clean got451134) (by decide)) (by decide)) (by decide))
    (union (l:=451344) (n:=840) (j:=452184) (t:=840) (union (l:=451344) (n:=420) (j:=451764) (t:=420) (union (l:=451344) (n:=210) (j:=451554) (t:=210) (window (cap:=456073) (l:=451344) (n:=210) clean got451344)
    (window (cap:=456073) (l:=451554) (n:=210) clean got451554) (by decide))
    (union (l:=451764) (n:=210) (j:=451974) (t:=210) (window (cap:=456073) (l:=451764) (n:=210) clean got451764)
    (window (cap:=456073) (l:=451974) (n:=210) clean got451974) (by decide)) (by decide))
    (union (l:=452184) (n:=420) (j:=452604) (t:=420) (union (l:=452184) (n:=210) (j:=452394) (t:=210) (window (cap:=456073) (l:=452184) (n:=210) clean got452184)
    (window (cap:=456073) (l:=452394) (n:=210) clean got452394) (by decide))
    (union (l:=452604) (n:=210) (j:=452814) (t:=210) (window (cap:=456073) (l:=452604) (n:=210) clean got452604)
    (window (cap:=456073) (l:=452814) (n:=210) clean got452814) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=453024) (n:=1470) (j:=454494) (t:=1580) (union (l:=453024) (n:=630) (j:=453654) (t:=840) (union (l:=453024) (n:=210) (j:=453234) (t:=420) (window (cap:=456073) (l:=453024) (n:=210) clean got453024)
    (union (l:=453234) (n:=210) (j:=453444) (t:=210) (window (cap:=456073) (l:=453234) (n:=210) clean got453234)
    (window (cap:=456073) (l:=453444) (n:=210) clean got453444) (by decide)) (by decide))
    (union (l:=453654) (n:=420) (j:=454074) (t:=420) (union (l:=453654) (n:=210) (j:=453864) (t:=210) (window (cap:=456073) (l:=453654) (n:=210) clean got453654)
    (window (cap:=456073) (l:=453864) (n:=210) clean got453864) (by decide))
    (union (l:=454074) (n:=210) (j:=454284) (t:=210) (window (cap:=456073) (l:=454074) (n:=210) clean got454074)
    (window (cap:=456073) (l:=454284) (n:=210) clean got454284) (by decide)) (by decide)) (by decide))
    (union (l:=454494) (n:=840) (j:=455334) (t:=740) (union (l:=454494) (n:=420) (j:=454914) (t:=420) (union (l:=454494) (n:=210) (j:=454704) (t:=210) (window (cap:=456073) (l:=454494) (n:=210) clean got454494)
    (window (cap:=456073) (l:=454704) (n:=210) clean got454704) (by decide))
    (union (l:=454914) (n:=210) (j:=455124) (t:=210) (window (cap:=456073) (l:=454914) (n:=210) clean got454914)
    (window (cap:=456073) (l:=455124) (n:=210) clean got455124) (by decide)) (by decide))
    (union (l:=455334) (n:=420) (j:=455754) (t:=320) (union (l:=455334) (n:=210) (j:=455544) (t:=210) (window (cap:=456073) (l:=455334) (n:=210) clean got455334)
    (window (cap:=456073) (l:=455544) (n:=210) clean got455544) (by decide))
    (union (l:=455754) (n:=210) (j:=455964) (t:=110) (window (cap:=456073) (l:=455754) (n:=210) clean got455754)
    (window (cap:=456073) (l:=455964) (n:=110) clean got455964) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk449874
