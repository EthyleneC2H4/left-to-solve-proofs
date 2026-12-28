import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got50001 : cover rest 66000 50001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got51001 : cover rest 66000 51001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got52001 : cover rest 66000 52001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got53001 : cover rest 66000 53001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got54001 : cover rest 66000 54001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got55001 : cover rest 66000 55001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got56001 : cover rest 66000 56001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got57001 : cover rest 66000 57001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got58001 : cover rest 66000 58001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got59001 : cover rest 66000 59001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got60001 : cover rest 66000 60001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got61001 : cover rest 66000 61001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got62001 : cover rest 66000 62001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got63001 : cover rest 66000 63001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got64001 : cover rest 66000 64001 1000=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got65001 : cover rest 66000 65001 1000=true := by decide +kernel

theorem chunk50001 : Safe 50001 16000 :=
  (union (l:=50001) (n:=8000) (j:=58001) (t:=8000) (union (l:=50001) (n:=4000) (j:=54001) (t:=4000) (union (l:=50001) (n:=2000) (j:=52001) (t:=2000) (union (l:=50001) (n:=1000) (j:=51001) (t:=1000) (window (cap:=66000) (l:=50001) (n:=1000) clean got50001)
    (window (cap:=66000) (l:=51001) (n:=1000) clean got51001) (by decide))
    (union (l:=52001) (n:=1000) (j:=53001) (t:=1000) (window (cap:=66000) (l:=52001) (n:=1000) clean got52001)
    (window (cap:=66000) (l:=53001) (n:=1000) clean got53001) (by decide)) (by decide))
    (union (l:=54001) (n:=2000) (j:=56001) (t:=2000) (union (l:=54001) (n:=1000) (j:=55001) (t:=1000) (window (cap:=66000) (l:=54001) (n:=1000) clean got54001)
    (window (cap:=66000) (l:=55001) (n:=1000) clean got55001) (by decide))
    (union (l:=56001) (n:=1000) (j:=57001) (t:=1000) (window (cap:=66000) (l:=56001) (n:=1000) clean got56001)
    (window (cap:=66000) (l:=57001) (n:=1000) clean got57001) (by decide)) (by decide)) (by decide))
    (union (l:=58001) (n:=4000) (j:=62001) (t:=4000) (union (l:=58001) (n:=2000) (j:=60001) (t:=2000) (union (l:=58001) (n:=1000) (j:=59001) (t:=1000) (window (cap:=66000) (l:=58001) (n:=1000) clean got58001)
    (window (cap:=66000) (l:=59001) (n:=1000) clean got59001) (by decide))
    (union (l:=60001) (n:=1000) (j:=61001) (t:=1000) (window (cap:=66000) (l:=60001) (n:=1000) clean got60001)
    (window (cap:=66000) (l:=61001) (n:=1000) clean got61001) (by decide)) (by decide))
    (union (l:=62001) (n:=2000) (j:=64001) (t:=2000) (union (l:=62001) (n:=1000) (j:=63001) (t:=1000) (window (cap:=66000) (l:=62001) (n:=1000) clean got62001)
    (window (cap:=66000) (l:=63001) (n:=1000) clean got63001) (by decide))
    (union (l:=64001) (n:=1000) (j:=65001) (t:=1000) (window (cap:=66000) (l:=64001) (n:=1000) clean got64001)
    (window (cap:=66000) (l:=65001) (n:=1000) clean got65001) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk50001
