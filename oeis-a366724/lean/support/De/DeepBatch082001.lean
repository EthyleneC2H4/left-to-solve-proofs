import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got82001 : cover rest 98000 82001 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got82980 : cover rest 98000 82980 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got83959 : cover rest 98000 83959 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got84938 : cover rest 98000 84938 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got85917 : cover rest 98000 85917 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got86896 : cover rest 98000 86896 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got87875 : cover rest 98000 87875 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got88854 : cover rest 98000 88854 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got89833 : cover rest 98000 89833 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got90812 : cover rest 98000 90812 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got91791 : cover rest 98000 91791 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got92770 : cover rest 98000 92770 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got93749 : cover rest 98000 93749 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got94728 : cover rest 98000 94728 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got95707 : cover rest 98000 95707 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got96686 : cover rest 98000 96686 979=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got97665 : cover rest 98000 97665 336=true := by decide +kernel

theorem chunk82001 : Safe 82001 16000 :=
  (union (l:=82001) (n:=7832) (j:=89833) (t:=8168) (union (l:=82001) (n:=3916) (j:=85917) (t:=3916) (union (l:=82001) (n:=1958) (j:=83959) (t:=1958) (union (l:=82001) (n:=979) (j:=82980) (t:=979) (window (cap:=98000) (l:=82001) (n:=979) clean got82001)
    (window (cap:=98000) (l:=82980) (n:=979) clean got82980) (by decide))
    (union (l:=83959) (n:=979) (j:=84938) (t:=979) (window (cap:=98000) (l:=83959) (n:=979) clean got83959)
    (window (cap:=98000) (l:=84938) (n:=979) clean got84938) (by decide)) (by decide))
    (union (l:=85917) (n:=1958) (j:=87875) (t:=1958) (union (l:=85917) (n:=979) (j:=86896) (t:=979) (window (cap:=98000) (l:=85917) (n:=979) clean got85917)
    (window (cap:=98000) (l:=86896) (n:=979) clean got86896) (by decide))
    (union (l:=87875) (n:=979) (j:=88854) (t:=979) (window (cap:=98000) (l:=87875) (n:=979) clean got87875)
    (window (cap:=98000) (l:=88854) (n:=979) clean got88854) (by decide)) (by decide)) (by decide))
    (union (l:=89833) (n:=3916) (j:=93749) (t:=4252) (union (l:=89833) (n:=1958) (j:=91791) (t:=1958) (union (l:=89833) (n:=979) (j:=90812) (t:=979) (window (cap:=98000) (l:=89833) (n:=979) clean got89833)
    (window (cap:=98000) (l:=90812) (n:=979) clean got90812) (by decide))
    (union (l:=91791) (n:=979) (j:=92770) (t:=979) (window (cap:=98000) (l:=91791) (n:=979) clean got91791)
    (window (cap:=98000) (l:=92770) (n:=979) clean got92770) (by decide)) (by decide))
    (union (l:=93749) (n:=1958) (j:=95707) (t:=2294) (union (l:=93749) (n:=979) (j:=94728) (t:=979) (window (cap:=98000) (l:=93749) (n:=979) clean got93749)
    (window (cap:=98000) (l:=94728) (n:=979) clean got94728) (by decide))
    (union (l:=95707) (n:=979) (j:=96686) (t:=1315) (window (cap:=98000) (l:=95707) (n:=979) clean got95707)
    (union (l:=96686) (n:=979) (j:=97665) (t:=336) (window (cap:=98000) (l:=96686) (n:=979) clean got96686)
    (window (cap:=98000) (l:=97665) (n:=336) clean got97665) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk82001
