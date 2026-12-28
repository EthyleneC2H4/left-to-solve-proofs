import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got98001 : cover rest 114000 98001 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got98843 : cover rest 114000 98843 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got99685 : cover rest 114000 99685 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got100527 : cover rest 114000 100527 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got101369 : cover rest 114000 101369 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got102211 : cover rest 114000 102211 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got103053 : cover rest 114000 103053 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got103895 : cover rest 114000 103895 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got104737 : cover rest 114000 104737 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got105579 : cover rest 114000 105579 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got106421 : cover rest 114000 106421 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got107263 : cover rest 114000 107263 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got108105 : cover rest 114000 108105 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got108947 : cover rest 114000 108947 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got109789 : cover rest 114000 109789 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got110631 : cover rest 114000 110631 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got111473 : cover rest 114000 111473 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got112315 : cover rest 114000 112315 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got113157 : cover rest 114000 113157 842=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got113999 : cover rest 114000 113999 2=true := by decide +kernel

theorem chunk98001 : Safe 98001 16000 :=
  (union (l:=98001) (n:=8420) (j:=106421) (t:=7580) (union (l:=98001) (n:=4210) (j:=102211) (t:=4210) (union (l:=98001) (n:=1684) (j:=99685) (t:=2526) (union (l:=98001) (n:=842) (j:=98843) (t:=842) (window (cap:=114000) (l:=98001) (n:=842) clean got98001)
    (window (cap:=114000) (l:=98843) (n:=842) clean got98843) (by decide))
    (union (l:=99685) (n:=842) (j:=100527) (t:=1684) (window (cap:=114000) (l:=99685) (n:=842) clean got99685)
    (union (l:=100527) (n:=842) (j:=101369) (t:=842) (window (cap:=114000) (l:=100527) (n:=842) clean got100527)
    (window (cap:=114000) (l:=101369) (n:=842) clean got101369) (by decide)) (by decide)) (by decide))
    (union (l:=102211) (n:=1684) (j:=103895) (t:=2526) (union (l:=102211) (n:=842) (j:=103053) (t:=842) (window (cap:=114000) (l:=102211) (n:=842) clean got102211)
    (window (cap:=114000) (l:=103053) (n:=842) clean got103053) (by decide))
    (union (l:=103895) (n:=842) (j:=104737) (t:=1684) (window (cap:=114000) (l:=103895) (n:=842) clean got103895)
    (union (l:=104737) (n:=842) (j:=105579) (t:=842) (window (cap:=114000) (l:=104737) (n:=842) clean got104737)
    (window (cap:=114000) (l:=105579) (n:=842) clean got105579) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=106421) (n:=4210) (j:=110631) (t:=3370) (union (l:=106421) (n:=1684) (j:=108105) (t:=2526) (union (l:=106421) (n:=842) (j:=107263) (t:=842) (window (cap:=114000) (l:=106421) (n:=842) clean got106421)
    (window (cap:=114000) (l:=107263) (n:=842) clean got107263) (by decide))
    (union (l:=108105) (n:=842) (j:=108947) (t:=1684) (window (cap:=114000) (l:=108105) (n:=842) clean got108105)
    (union (l:=108947) (n:=842) (j:=109789) (t:=842) (window (cap:=114000) (l:=108947) (n:=842) clean got108947)
    (window (cap:=114000) (l:=109789) (n:=842) clean got109789) (by decide)) (by decide)) (by decide))
    (union (l:=110631) (n:=1684) (j:=112315) (t:=1686) (union (l:=110631) (n:=842) (j:=111473) (t:=842) (window (cap:=114000) (l:=110631) (n:=842) clean got110631)
    (window (cap:=114000) (l:=111473) (n:=842) clean got111473) (by decide))
    (union (l:=112315) (n:=842) (j:=113157) (t:=844) (window (cap:=114000) (l:=112315) (n:=842) clean got112315)
    (union (l:=113157) (n:=842) (j:=113999) (t:=2) (window (cap:=114000) (l:=113157) (n:=842) clean got113157)
    (window (cap:=114000) (l:=113999) (n:=2) clean got113999) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk98001
