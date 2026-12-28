import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got657460 : cover rest 342540 657460 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got657740 : cover rest 342540 657740 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got658020 : cover rest 342540 658020 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got658300 : cover rest 342540 658300 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got658580 : cover rest 342540 658580 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got658860 : cover rest 342540 658860 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got659140 : cover rest 342540 659140 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got659420 : cover rest 342540 659420 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got659700 : cover rest 342540 659700 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got659980 : cover rest 342540 659980 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got660260 : cover rest 342540 660260 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got660540 : cover rest 342540 660540 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got660820 : cover rest 342540 660820 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got661100 : cover rest 342540 661100 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got661380 : cover rest 342540 661380 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got661660 : cover rest 342540 661660 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got661940 : cover rest 342540 661940 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got662220 : cover rest 342540 662220 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got662500 : cover rest 342540 662500 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got662780 : cover rest 342540 662780 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got663060 : cover rest 342540 663060 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got663340 : cover rest 342540 663340 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got663620 : cover rest 342540 663620 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got663900 : cover rest 342540 663900 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got664180 : cover rest 342540 664180 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got664460 : cover rest 342540 664460 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got664740 : cover rest 342540 664740 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got665020 : cover rest 342540 665020 280=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got665300 : cover rest 342540 665300 42=true := by decide +kernel

theorem chunk657460 : Safe 657460 7882 :=
  (union (l:=657460) (n:=3920) (j:=661380) (t:=3962) (union (l:=657460) (n:=1960) (j:=659420) (t:=1960) (union (l:=657460) (n:=840) (j:=658300) (t:=1120) (union (l:=657460) (n:=280) (j:=657740) (t:=560) (window (cap:=342540) (l:=657460) (n:=280) clean got657460)
    (union (l:=657740) (n:=280) (j:=658020) (t:=280) (window (cap:=342540) (l:=657740) (n:=280) clean got657740)
    (window (cap:=342540) (l:=658020) (n:=280) clean got658020) (by decide)) (by decide))
    (union (l:=658300) (n:=560) (j:=658860) (t:=560) (union (l:=658300) (n:=280) (j:=658580) (t:=280) (window (cap:=342540) (l:=658300) (n:=280) clean got658300)
    (window (cap:=342540) (l:=658580) (n:=280) clean got658580) (by decide))
    (union (l:=658860) (n:=280) (j:=659140) (t:=280) (window (cap:=342540) (l:=658860) (n:=280) clean got658860)
    (window (cap:=342540) (l:=659140) (n:=280) clean got659140) (by decide)) (by decide)) (by decide))
    (union (l:=659420) (n:=840) (j:=660260) (t:=1120) (union (l:=659420) (n:=280) (j:=659700) (t:=560) (window (cap:=342540) (l:=659420) (n:=280) clean got659420)
    (union (l:=659700) (n:=280) (j:=659980) (t:=280) (window (cap:=342540) (l:=659700) (n:=280) clean got659700)
    (window (cap:=342540) (l:=659980) (n:=280) clean got659980) (by decide)) (by decide))
    (union (l:=660260) (n:=560) (j:=660820) (t:=560) (union (l:=660260) (n:=280) (j:=660540) (t:=280) (window (cap:=342540) (l:=660260) (n:=280) clean got660260)
    (window (cap:=342540) (l:=660540) (n:=280) clean got660540) (by decide))
    (union (l:=660820) (n:=280) (j:=661100) (t:=280) (window (cap:=342540) (l:=660820) (n:=280) clean got660820)
    (window (cap:=342540) (l:=661100) (n:=280) clean got661100) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=661380) (n:=1960) (j:=663340) (t:=2002) (union (l:=661380) (n:=840) (j:=662220) (t:=1120) (union (l:=661380) (n:=280) (j:=661660) (t:=560) (window (cap:=342540) (l:=661380) (n:=280) clean got661380)
    (union (l:=661660) (n:=280) (j:=661940) (t:=280) (window (cap:=342540) (l:=661660) (n:=280) clean got661660)
    (window (cap:=342540) (l:=661940) (n:=280) clean got661940) (by decide)) (by decide))
    (union (l:=662220) (n:=560) (j:=662780) (t:=560) (union (l:=662220) (n:=280) (j:=662500) (t:=280) (window (cap:=342540) (l:=662220) (n:=280) clean got662220)
    (window (cap:=342540) (l:=662500) (n:=280) clean got662500) (by decide))
    (union (l:=662780) (n:=280) (j:=663060) (t:=280) (window (cap:=342540) (l:=662780) (n:=280) clean got662780)
    (window (cap:=342540) (l:=663060) (n:=280) clean got663060) (by decide)) (by decide)) (by decide))
    (union (l:=663340) (n:=1120) (j:=664460) (t:=882) (union (l:=663340) (n:=560) (j:=663900) (t:=560) (union (l:=663340) (n:=280) (j:=663620) (t:=280) (window (cap:=342540) (l:=663340) (n:=280) clean got663340)
    (window (cap:=342540) (l:=663620) (n:=280) clean got663620) (by decide))
    (union (l:=663900) (n:=280) (j:=664180) (t:=280) (window (cap:=342540) (l:=663900) (n:=280) clean got663900)
    (window (cap:=342540) (l:=664180) (n:=280) clean got664180) (by decide)) (by decide))
    (union (l:=664460) (n:=560) (j:=665020) (t:=322) (union (l:=664460) (n:=280) (j:=664740) (t:=280) (window (cap:=342540) (l:=664460) (n:=280) clean got664460)
    (window (cap:=342540) (l:=664740) (n:=280) clean got664740) (by decide))
    (union (l:=665020) (n:=280) (j:=665300) (t:=42) (window (cap:=342540) (l:=665020) (n:=280) clean got665020)
    (window (cap:=342540) (l:=665300) (n:=42) clean got665300) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk657460
