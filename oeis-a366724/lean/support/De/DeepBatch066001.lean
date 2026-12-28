import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got66001 : cover rest 82000 66001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got67001 : cover rest 82000 67001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got68001 : cover rest 82000 68001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got69001 : cover rest 82000 69001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got70001 : cover rest 82000 70001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got71001 : cover rest 82000 71001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got72001 : cover rest 82000 72001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got73001 : cover rest 82000 73001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got74001 : cover rest 82000 74001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got75001 : cover rest 82000 75001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got76001 : cover rest 82000 76001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got77001 : cover rest 82000 77001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got78001 : cover rest 82000 78001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got79001 : cover rest 82000 79001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got80001 : cover rest 82000 80001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got81001 : cover rest 82000 81001 1000=true := by decide +kernel

theorem chunk66001 : Safe 66001 16000 :=
  (union (l:=66001) (n:=8000) (j:=74001) (t:=8000) (union (l:=66001) (n:=4000) (j:=70001) (t:=4000) (union (l:=66001) (n:=2000) (j:=68001) (t:=2000) (union (l:=66001) (n:=1000) (j:=67001) (t:=1000) (window (cap:=82000) (l:=66001) (n:=1000) clean got66001)
    (window (cap:=82000) (l:=67001) (n:=1000) clean got67001) (by decide))
    (union (l:=68001) (n:=1000) (j:=69001) (t:=1000) (window (cap:=82000) (l:=68001) (n:=1000) clean got68001)
    (window (cap:=82000) (l:=69001) (n:=1000) clean got69001) (by decide)) (by decide))
    (union (l:=70001) (n:=2000) (j:=72001) (t:=2000) (union (l:=70001) (n:=1000) (j:=71001) (t:=1000) (window (cap:=82000) (l:=70001) (n:=1000) clean got70001)
    (window (cap:=82000) (l:=71001) (n:=1000) clean got71001) (by decide))
    (union (l:=72001) (n:=1000) (j:=73001) (t:=1000) (window (cap:=82000) (l:=72001) (n:=1000) clean got72001)
    (window (cap:=82000) (l:=73001) (n:=1000) clean got73001) (by decide)) (by decide)) (by decide))
    (union (l:=74001) (n:=4000) (j:=78001) (t:=4000) (union (l:=74001) (n:=2000) (j:=76001) (t:=2000) (union (l:=74001) (n:=1000) (j:=75001) (t:=1000) (window (cap:=82000) (l:=74001) (n:=1000) clean got74001)
    (window (cap:=82000) (l:=75001) (n:=1000) clean got75001) (by decide))
    (union (l:=76001) (n:=1000) (j:=77001) (t:=1000) (window (cap:=82000) (l:=76001) (n:=1000) clean got76001)
    (window (cap:=82000) (l:=77001) (n:=1000) clean got77001) (by decide)) (by decide))
    (union (l:=78001) (n:=2000) (j:=80001) (t:=2000) (union (l:=78001) (n:=1000) (j:=79001) (t:=1000) (window (cap:=82000) (l:=78001) (n:=1000) clean got78001)
    (window (cap:=82000) (l:=79001) (n:=1000) clean got79001) (by decide))
    (union (l:=80001) (n:=1000) (j:=81001) (t:=1000) (window (cap:=82000) (l:=80001) (n:=1000) clean got80001)
    (window (cap:=82000) (l:=81001) (n:=1000) clean got81001) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk66001
