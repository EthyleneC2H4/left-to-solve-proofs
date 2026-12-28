import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got834318 : cover rest 165682 834318 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got834897 : cover rest 165682 834897 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got835476 : cover rest 165682 835476 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got836055 : cover rest 165682 836055 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got836634 : cover rest 165682 836634 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got837213 : cover rest 165682 837213 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got837792 : cover rest 165682 837792 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got838371 : cover rest 165682 838371 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got838950 : cover rest 165682 838950 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got839529 : cover rest 165682 839529 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got840108 : cover rest 165682 840108 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got840687 : cover rest 165682 840687 579=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got841266 : cover rest 165682 841266 4=true := by decide +kernel

theorem chunk834318 : Safe 834318 6952 :=
  (union (l:=834318) (n:=3474) (j:=837792) (t:=3478) (union (l:=834318) (n:=1737) (j:=836055) (t:=1737) (union (l:=834318) (n:=579) (j:=834897) (t:=1158) (window (cap:=165682) (l:=834318) (n:=579) clean got834318)
    (union (l:=834897) (n:=579) (j:=835476) (t:=579) (window (cap:=165682) (l:=834897) (n:=579) clean got834897)
    (window (cap:=165682) (l:=835476) (n:=579) clean got835476) (by decide)) (by decide))
    (union (l:=836055) (n:=579) (j:=836634) (t:=1158) (window (cap:=165682) (l:=836055) (n:=579) clean got836055)
    (union (l:=836634) (n:=579) (j:=837213) (t:=579) (window (cap:=165682) (l:=836634) (n:=579) clean got836634)
    (window (cap:=165682) (l:=837213) (n:=579) clean got837213) (by decide)) (by decide)) (by decide))
    (union (l:=837792) (n:=1737) (j:=839529) (t:=1741) (union (l:=837792) (n:=579) (j:=838371) (t:=1158) (window (cap:=165682) (l:=837792) (n:=579) clean got837792)
    (union (l:=838371) (n:=579) (j:=838950) (t:=579) (window (cap:=165682) (l:=838371) (n:=579) clean got838371)
    (window (cap:=165682) (l:=838950) (n:=579) clean got838950) (by decide)) (by decide))
    (union (l:=839529) (n:=1158) (j:=840687) (t:=583) (union (l:=839529) (n:=579) (j:=840108) (t:=579) (window (cap:=165682) (l:=839529) (n:=579) clean got839529)
    (window (cap:=165682) (l:=840108) (n:=579) clean got840108) (by decide))
    (union (l:=840687) (n:=579) (j:=841266) (t:=4) (window (cap:=165682) (l:=840687) (n:=579) clean got840687)
    (window (cap:=165682) (l:=841266) (n:=4) clean got841266) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk834318
