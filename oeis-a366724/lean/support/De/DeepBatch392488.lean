import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got392488 : cover rest 399211 392488 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got392728 : cover rest 399211 392728 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got392968 : cover rest 399211 392968 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got393208 : cover rest 399211 393208 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got393448 : cover rest 399211 393448 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got393688 : cover rest 399211 393688 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got393928 : cover rest 399211 393928 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got394168 : cover rest 399211 394168 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got394408 : cover rest 399211 394408 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got394648 : cover rest 399211 394648 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got394888 : cover rest 399211 394888 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got395128 : cover rest 399211 395128 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got395368 : cover rest 399211 395368 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got395608 : cover rest 399211 395608 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got395848 : cover rest 399211 395848 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got396088 : cover rest 399211 396088 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got396328 : cover rest 399211 396328 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got396568 : cover rest 399211 396568 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got396808 : cover rest 399211 396808 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got397048 : cover rest 399211 397048 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got397288 : cover rest 399211 397288 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got397528 : cover rest 399211 397528 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got397768 : cover rest 399211 397768 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got398008 : cover rest 399211 398008 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got398248 : cover rest 399211 398248 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got398488 : cover rest 399211 398488 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got398728 : cover rest 399211 398728 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got398968 : cover rest 399211 398968 240=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got399208 : cover rest 399211 399208 4=true := by decide +kernel

theorem chunk392488 : Safe 392488 6724 :=
  (union (l:=392488) (n:=3360) (j:=395848) (t:=3364) (union (l:=392488) (n:=1680) (j:=394168) (t:=1680) (union (l:=392488) (n:=720) (j:=393208) (t:=960) (union (l:=392488) (n:=240) (j:=392728) (t:=480) (window (cap:=399211) (l:=392488) (n:=240) clean got392488)
    (union (l:=392728) (n:=240) (j:=392968) (t:=240) (window (cap:=399211) (l:=392728) (n:=240) clean got392728)
    (window (cap:=399211) (l:=392968) (n:=240) clean got392968) (by decide)) (by decide))
    (union (l:=393208) (n:=480) (j:=393688) (t:=480) (union (l:=393208) (n:=240) (j:=393448) (t:=240) (window (cap:=399211) (l:=393208) (n:=240) clean got393208)
    (window (cap:=399211) (l:=393448) (n:=240) clean got393448) (by decide))
    (union (l:=393688) (n:=240) (j:=393928) (t:=240) (window (cap:=399211) (l:=393688) (n:=240) clean got393688)
    (window (cap:=399211) (l:=393928) (n:=240) clean got393928) (by decide)) (by decide)) (by decide))
    (union (l:=394168) (n:=720) (j:=394888) (t:=960) (union (l:=394168) (n:=240) (j:=394408) (t:=480) (window (cap:=399211) (l:=394168) (n:=240) clean got394168)
    (union (l:=394408) (n:=240) (j:=394648) (t:=240) (window (cap:=399211) (l:=394408) (n:=240) clean got394408)
    (window (cap:=399211) (l:=394648) (n:=240) clean got394648) (by decide)) (by decide))
    (union (l:=394888) (n:=480) (j:=395368) (t:=480) (union (l:=394888) (n:=240) (j:=395128) (t:=240) (window (cap:=399211) (l:=394888) (n:=240) clean got394888)
    (window (cap:=399211) (l:=395128) (n:=240) clean got395128) (by decide))
    (union (l:=395368) (n:=240) (j:=395608) (t:=240) (window (cap:=399211) (l:=395368) (n:=240) clean got395368)
    (window (cap:=399211) (l:=395608) (n:=240) clean got395608) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=395848) (n:=1680) (j:=397528) (t:=1684) (union (l:=395848) (n:=720) (j:=396568) (t:=960) (union (l:=395848) (n:=240) (j:=396088) (t:=480) (window (cap:=399211) (l:=395848) (n:=240) clean got395848)
    (union (l:=396088) (n:=240) (j:=396328) (t:=240) (window (cap:=399211) (l:=396088) (n:=240) clean got396088)
    (window (cap:=399211) (l:=396328) (n:=240) clean got396328) (by decide)) (by decide))
    (union (l:=396568) (n:=480) (j:=397048) (t:=480) (union (l:=396568) (n:=240) (j:=396808) (t:=240) (window (cap:=399211) (l:=396568) (n:=240) clean got396568)
    (window (cap:=399211) (l:=396808) (n:=240) clean got396808) (by decide))
    (union (l:=397048) (n:=240) (j:=397288) (t:=240) (window (cap:=399211) (l:=397048) (n:=240) clean got397048)
    (window (cap:=399211) (l:=397288) (n:=240) clean got397288) (by decide)) (by decide)) (by decide))
    (union (l:=397528) (n:=960) (j:=398488) (t:=724) (union (l:=397528) (n:=480) (j:=398008) (t:=480) (union (l:=397528) (n:=240) (j:=397768) (t:=240) (window (cap:=399211) (l:=397528) (n:=240) clean got397528)
    (window (cap:=399211) (l:=397768) (n:=240) clean got397768) (by decide))
    (union (l:=398008) (n:=240) (j:=398248) (t:=240) (window (cap:=399211) (l:=398008) (n:=240) clean got398008)
    (window (cap:=399211) (l:=398248) (n:=240) clean got398248) (by decide)) (by decide))
    (union (l:=398488) (n:=480) (j:=398968) (t:=244) (union (l:=398488) (n:=240) (j:=398728) (t:=240) (window (cap:=399211) (l:=398488) (n:=240) clean got398488)
    (window (cap:=399211) (l:=398728) (n:=240) clean got398728) (by decide))
    (union (l:=398968) (n:=240) (j:=399208) (t:=4) (window (cap:=399211) (l:=398968) (n:=240) clean got398968)
    (window (cap:=399211) (l:=399208) (n:=4) clean got399208) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk392488
