import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got114001 : cover rest 130000 114001 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got114739 : cover rest 130000 114739 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got115477 : cover rest 130000 115477 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got116215 : cover rest 130000 116215 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got116953 : cover rest 130000 116953 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got117691 : cover rest 130000 117691 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got118429 : cover rest 130000 118429 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got119167 : cover rest 130000 119167 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got119905 : cover rest 130000 119905 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got120643 : cover rest 130000 120643 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got121381 : cover rest 130000 121381 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got122119 : cover rest 130000 122119 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got122857 : cover rest 130000 122857 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got123595 : cover rest 130000 123595 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got124333 : cover rest 130000 124333 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got125071 : cover rest 130000 125071 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got125809 : cover rest 130000 125809 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got126547 : cover rest 130000 126547 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got127285 : cover rest 130000 127285 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got128023 : cover rest 130000 128023 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got128761 : cover rest 130000 128761 738=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got129499 : cover rest 130000 129499 502=true := by decide +kernel

theorem chunk114001 : Safe 114001 16000 :=
  (union (l:=114001) (n:=8118) (j:=122119) (t:=7882) (union (l:=114001) (n:=3690) (j:=117691) (t:=4428) (union (l:=114001) (n:=1476) (j:=115477) (t:=2214) (union (l:=114001) (n:=738) (j:=114739) (t:=738) (window (cap:=130000) (l:=114001) (n:=738) clean got114001)
    (window (cap:=130000) (l:=114739) (n:=738) clean got114739) (by decide))
    (union (l:=115477) (n:=738) (j:=116215) (t:=1476) (window (cap:=130000) (l:=115477) (n:=738) clean got115477)
    (union (l:=116215) (n:=738) (j:=116953) (t:=738) (window (cap:=130000) (l:=116215) (n:=738) clean got116215)
    (window (cap:=130000) (l:=116953) (n:=738) clean got116953) (by decide)) (by decide)) (by decide))
    (union (l:=117691) (n:=2214) (j:=119905) (t:=2214) (union (l:=117691) (n:=738) (j:=118429) (t:=1476) (window (cap:=130000) (l:=117691) (n:=738) clean got117691)
    (union (l:=118429) (n:=738) (j:=119167) (t:=738) (window (cap:=130000) (l:=118429) (n:=738) clean got118429)
    (window (cap:=130000) (l:=119167) (n:=738) clean got119167) (by decide)) (by decide))
    (union (l:=119905) (n:=738) (j:=120643) (t:=1476) (window (cap:=130000) (l:=119905) (n:=738) clean got119905)
    (union (l:=120643) (n:=738) (j:=121381) (t:=738) (window (cap:=130000) (l:=120643) (n:=738) clean got120643)
    (window (cap:=130000) (l:=121381) (n:=738) clean got121381) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=122119) (n:=3690) (j:=125809) (t:=4192) (union (l:=122119) (n:=1476) (j:=123595) (t:=2214) (union (l:=122119) (n:=738) (j:=122857) (t:=738) (window (cap:=130000) (l:=122119) (n:=738) clean got122119)
    (window (cap:=130000) (l:=122857) (n:=738) clean got122857) (by decide))
    (union (l:=123595) (n:=738) (j:=124333) (t:=1476) (window (cap:=130000) (l:=123595) (n:=738) clean got123595)
    (union (l:=124333) (n:=738) (j:=125071) (t:=738) (window (cap:=130000) (l:=124333) (n:=738) clean got124333)
    (window (cap:=130000) (l:=125071) (n:=738) clean got125071) (by decide)) (by decide)) (by decide))
    (union (l:=125809) (n:=2214) (j:=128023) (t:=1978) (union (l:=125809) (n:=738) (j:=126547) (t:=1476) (window (cap:=130000) (l:=125809) (n:=738) clean got125809)
    (union (l:=126547) (n:=738) (j:=127285) (t:=738) (window (cap:=130000) (l:=126547) (n:=738) clean got126547)
    (window (cap:=130000) (l:=127285) (n:=738) clean got127285) (by decide)) (by decide))
    (union (l:=128023) (n:=738) (j:=128761) (t:=1240) (window (cap:=130000) (l:=128023) (n:=738) clean got128023)
    (union (l:=128761) (n:=738) (j:=129499) (t:=502) (window (cap:=130000) (l:=128761) (n:=738) clean got128761)
    (window (cap:=130000) (l:=129499) (n:=502) clean got129499) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk114001
