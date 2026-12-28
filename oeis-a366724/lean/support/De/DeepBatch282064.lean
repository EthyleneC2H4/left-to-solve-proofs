import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got282064 : cover rest 291339 282064 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got282393 : cover rest 291339 282393 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got282722 : cover rest 291339 282722 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got283051 : cover rest 291339 283051 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got283380 : cover rest 291339 283380 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got283709 : cover rest 291339 283709 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got284038 : cover rest 291339 284038 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got284367 : cover rest 291339 284367 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got284696 : cover rest 291339 284696 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got285025 : cover rest 291339 285025 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got285354 : cover rest 291339 285354 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got285683 : cover rest 291339 285683 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got286012 : cover rest 291339 286012 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got286341 : cover rest 291339 286341 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got286670 : cover rest 291339 286670 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got286999 : cover rest 291339 286999 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got287328 : cover rest 291339 287328 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got287657 : cover rest 291339 287657 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got287986 : cover rest 291339 287986 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got288315 : cover rest 291339 288315 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got288644 : cover rest 291339 288644 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got288973 : cover rest 291339 288973 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got289302 : cover rest 291339 289302 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got289631 : cover rest 291339 289631 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got289960 : cover rest 291339 289960 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got290289 : cover rest 291339 290289 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got290618 : cover rest 291339 290618 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got290947 : cover rest 291339 290947 329=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got291276 : cover rest 291339 291276 64=true := by decide +kernel

theorem chunk282064 : Safe 282064 9276 :=
  (union (l:=282064) (n:=4606) (j:=286670) (t:=4670) (union (l:=282064) (n:=2303) (j:=284367) (t:=2303) (union (l:=282064) (n:=987) (j:=283051) (t:=1316) (union (l:=282064) (n:=329) (j:=282393) (t:=658) (window (cap:=291339) (l:=282064) (n:=329) clean got282064)
    (union (l:=282393) (n:=329) (j:=282722) (t:=329) (window (cap:=291339) (l:=282393) (n:=329) clean got282393)
    (window (cap:=291339) (l:=282722) (n:=329) clean got282722) (by decide)) (by decide))
    (union (l:=283051) (n:=658) (j:=283709) (t:=658) (union (l:=283051) (n:=329) (j:=283380) (t:=329) (window (cap:=291339) (l:=283051) (n:=329) clean got283051)
    (window (cap:=291339) (l:=283380) (n:=329) clean got283380) (by decide))
    (union (l:=283709) (n:=329) (j:=284038) (t:=329) (window (cap:=291339) (l:=283709) (n:=329) clean got283709)
    (window (cap:=291339) (l:=284038) (n:=329) clean got284038) (by decide)) (by decide)) (by decide))
    (union (l:=284367) (n:=987) (j:=285354) (t:=1316) (union (l:=284367) (n:=329) (j:=284696) (t:=658) (window (cap:=291339) (l:=284367) (n:=329) clean got284367)
    (union (l:=284696) (n:=329) (j:=285025) (t:=329) (window (cap:=291339) (l:=284696) (n:=329) clean got284696)
    (window (cap:=291339) (l:=285025) (n:=329) clean got285025) (by decide)) (by decide))
    (union (l:=285354) (n:=658) (j:=286012) (t:=658) (union (l:=285354) (n:=329) (j:=285683) (t:=329) (window (cap:=291339) (l:=285354) (n:=329) clean got285354)
    (window (cap:=291339) (l:=285683) (n:=329) clean got285683) (by decide))
    (union (l:=286012) (n:=329) (j:=286341) (t:=329) (window (cap:=291339) (l:=286012) (n:=329) clean got286012)
    (window (cap:=291339) (l:=286341) (n:=329) clean got286341) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=286670) (n:=2303) (j:=288973) (t:=2367) (union (l:=286670) (n:=987) (j:=287657) (t:=1316) (union (l:=286670) (n:=329) (j:=286999) (t:=658) (window (cap:=291339) (l:=286670) (n:=329) clean got286670)
    (union (l:=286999) (n:=329) (j:=287328) (t:=329) (window (cap:=291339) (l:=286999) (n:=329) clean got286999)
    (window (cap:=291339) (l:=287328) (n:=329) clean got287328) (by decide)) (by decide))
    (union (l:=287657) (n:=658) (j:=288315) (t:=658) (union (l:=287657) (n:=329) (j:=287986) (t:=329) (window (cap:=291339) (l:=287657) (n:=329) clean got287657)
    (window (cap:=291339) (l:=287986) (n:=329) clean got287986) (by decide))
    (union (l:=288315) (n:=329) (j:=288644) (t:=329) (window (cap:=291339) (l:=288315) (n:=329) clean got288315)
    (window (cap:=291339) (l:=288644) (n:=329) clean got288644) (by decide)) (by decide)) (by decide))
    (union (l:=288973) (n:=1316) (j:=290289) (t:=1051) (union (l:=288973) (n:=658) (j:=289631) (t:=658) (union (l:=288973) (n:=329) (j:=289302) (t:=329) (window (cap:=291339) (l:=288973) (n:=329) clean got288973)
    (window (cap:=291339) (l:=289302) (n:=329) clean got289302) (by decide))
    (union (l:=289631) (n:=329) (j:=289960) (t:=329) (window (cap:=291339) (l:=289631) (n:=329) clean got289631)
    (window (cap:=291339) (l:=289960) (n:=329) clean got289960) (by decide)) (by decide))
    (union (l:=290289) (n:=658) (j:=290947) (t:=393) (union (l:=290289) (n:=329) (j:=290618) (t:=329) (window (cap:=291339) (l:=290289) (n:=329) clean got290289)
    (window (cap:=291339) (l:=290618) (n:=329) clean got290618) (by decide))
    (union (l:=290947) (n:=329) (j:=291276) (t:=64) (window (cap:=291339) (l:=290947) (n:=329) clean got290947)
    (window (cap:=291339) (l:=291276) (n:=64) clean got291276) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk282064
