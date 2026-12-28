import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got480874 : cover rest 487073 480874 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got481071 : cover rest 487073 481071 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got481268 : cover rest 487073 481268 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got481465 : cover rest 487073 481465 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got481662 : cover rest 487073 481662 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got481859 : cover rest 487073 481859 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got482056 : cover rest 487073 482056 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got482253 : cover rest 487073 482253 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got482450 : cover rest 487073 482450 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got482647 : cover rest 487073 482647 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got482844 : cover rest 487073 482844 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got483041 : cover rest 487073 483041 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got483238 : cover rest 487073 483238 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got483435 : cover rest 487073 483435 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got483632 : cover rest 487073 483632 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got483829 : cover rest 487073 483829 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got484026 : cover rest 487073 484026 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got484223 : cover rest 487073 484223 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got484420 : cover rest 487073 484420 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got484617 : cover rest 487073 484617 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got484814 : cover rest 487073 484814 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got485011 : cover rest 487073 485011 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got485208 : cover rest 487073 485208 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got485405 : cover rest 487073 485405 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got485602 : cover rest 487073 485602 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got485799 : cover rest 487073 485799 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got485996 : cover rest 487073 485996 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got486193 : cover rest 487073 486193 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got486390 : cover rest 487073 486390 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got486587 : cover rest 487073 486587 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got486784 : cover rest 487073 486784 197=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got486981 : cover rest 487073 486981 93=true := by decide +kernel

theorem chunk480874 : Safe 480874 6200 :=
  (union (l:=480874) (n:=3152) (j:=484026) (t:=3048) (union (l:=480874) (n:=1576) (j:=482450) (t:=1576) (union (l:=480874) (n:=788) (j:=481662) (t:=788) (union (l:=480874) (n:=394) (j:=481268) (t:=394) (union (l:=480874) (n:=197) (j:=481071) (t:=197) (window (cap:=487073) (l:=480874) (n:=197) clean got480874)
    (window (cap:=487073) (l:=481071) (n:=197) clean got481071) (by decide))
    (union (l:=481268) (n:=197) (j:=481465) (t:=197) (window (cap:=487073) (l:=481268) (n:=197) clean got481268)
    (window (cap:=487073) (l:=481465) (n:=197) clean got481465) (by decide)) (by decide))
    (union (l:=481662) (n:=394) (j:=482056) (t:=394) (union (l:=481662) (n:=197) (j:=481859) (t:=197) (window (cap:=487073) (l:=481662) (n:=197) clean got481662)
    (window (cap:=487073) (l:=481859) (n:=197) clean got481859) (by decide))
    (union (l:=482056) (n:=197) (j:=482253) (t:=197) (window (cap:=487073) (l:=482056) (n:=197) clean got482056)
    (window (cap:=487073) (l:=482253) (n:=197) clean got482253) (by decide)) (by decide)) (by decide))
    (union (l:=482450) (n:=788) (j:=483238) (t:=788) (union (l:=482450) (n:=394) (j:=482844) (t:=394) (union (l:=482450) (n:=197) (j:=482647) (t:=197) (window (cap:=487073) (l:=482450) (n:=197) clean got482450)
    (window (cap:=487073) (l:=482647) (n:=197) clean got482647) (by decide))
    (union (l:=482844) (n:=197) (j:=483041) (t:=197) (window (cap:=487073) (l:=482844) (n:=197) clean got482844)
    (window (cap:=487073) (l:=483041) (n:=197) clean got483041) (by decide)) (by decide))
    (union (l:=483238) (n:=394) (j:=483632) (t:=394) (union (l:=483238) (n:=197) (j:=483435) (t:=197) (window (cap:=487073) (l:=483238) (n:=197) clean got483238)
    (window (cap:=487073) (l:=483435) (n:=197) clean got483435) (by decide))
    (union (l:=483632) (n:=197) (j:=483829) (t:=197) (window (cap:=487073) (l:=483632) (n:=197) clean got483632)
    (window (cap:=487073) (l:=483829) (n:=197) clean got483829) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=484026) (n:=1576) (j:=485602) (t:=1472) (union (l:=484026) (n:=788) (j:=484814) (t:=788) (union (l:=484026) (n:=394) (j:=484420) (t:=394) (union (l:=484026) (n:=197) (j:=484223) (t:=197) (window (cap:=487073) (l:=484026) (n:=197) clean got484026)
    (window (cap:=487073) (l:=484223) (n:=197) clean got484223) (by decide))
    (union (l:=484420) (n:=197) (j:=484617) (t:=197) (window (cap:=487073) (l:=484420) (n:=197) clean got484420)
    (window (cap:=487073) (l:=484617) (n:=197) clean got484617) (by decide)) (by decide))
    (union (l:=484814) (n:=394) (j:=485208) (t:=394) (union (l:=484814) (n:=197) (j:=485011) (t:=197) (window (cap:=487073) (l:=484814) (n:=197) clean got484814)
    (window (cap:=487073) (l:=485011) (n:=197) clean got485011) (by decide))
    (union (l:=485208) (n:=197) (j:=485405) (t:=197) (window (cap:=487073) (l:=485208) (n:=197) clean got485208)
    (window (cap:=487073) (l:=485405) (n:=197) clean got485405) (by decide)) (by decide)) (by decide))
    (union (l:=485602) (n:=788) (j:=486390) (t:=684) (union (l:=485602) (n:=394) (j:=485996) (t:=394) (union (l:=485602) (n:=197) (j:=485799) (t:=197) (window (cap:=487073) (l:=485602) (n:=197) clean got485602)
    (window (cap:=487073) (l:=485799) (n:=197) clean got485799) (by decide))
    (union (l:=485996) (n:=197) (j:=486193) (t:=197) (window (cap:=487073) (l:=485996) (n:=197) clean got485996)
    (window (cap:=487073) (l:=486193) (n:=197) clean got486193) (by decide)) (by decide))
    (union (l:=486390) (n:=394) (j:=486784) (t:=290) (union (l:=486390) (n:=197) (j:=486587) (t:=197) (window (cap:=487073) (l:=486390) (n:=197) clean got486390)
    (window (cap:=487073) (l:=486587) (n:=197) clean got486587) (by decide))
    (union (l:=486784) (n:=197) (j:=486981) (t:=93) (window (cap:=487073) (l:=486784) (n:=197) clean got486784)
    (window (cap:=487073) (l:=486981) (n:=93) clean got486981) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk480874
