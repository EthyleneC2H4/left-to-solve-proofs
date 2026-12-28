import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got130001 : cover rest 146000 130001 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got130658 : cover rest 146000 130658 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got131315 : cover rest 146000 131315 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got131972 : cover rest 146000 131972 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got132629 : cover rest 146000 132629 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got133286 : cover rest 146000 133286 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got133943 : cover rest 146000 133943 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got134600 : cover rest 146000 134600 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got135257 : cover rest 146000 135257 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got135914 : cover rest 146000 135914 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got136571 : cover rest 146000 136571 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got137228 : cover rest 146000 137228 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got137885 : cover rest 146000 137885 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got138542 : cover rest 146000 138542 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got139199 : cover rest 146000 139199 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got139856 : cover rest 146000 139856 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got140513 : cover rest 146000 140513 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got141170 : cover rest 146000 141170 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got141827 : cover rest 146000 141827 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got142484 : cover rest 146000 142484 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got143141 : cover rest 146000 143141 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got143798 : cover rest 146000 143798 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got144455 : cover rest 146000 144455 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got145112 : cover rest 146000 145112 657=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got145769 : cover rest 146000 145769 232=true := by decide +kernel

theorem chunk130001 : Safe 130001 16000 :=
  (union (l:=130001) (n:=7884) (j:=137885) (t:=8116) (union (l:=130001) (n:=3942) (j:=133943) (t:=3942) (union (l:=130001) (n:=1971) (j:=131972) (t:=1971) (union (l:=130001) (n:=657) (j:=130658) (t:=1314) (window (cap:=146000) (l:=130001) (n:=657) clean got130001)
    (union (l:=130658) (n:=657) (j:=131315) (t:=657) (window (cap:=146000) (l:=130658) (n:=657) clean got130658)
    (window (cap:=146000) (l:=131315) (n:=657) clean got131315) (by decide)) (by decide))
    (union (l:=131972) (n:=657) (j:=132629) (t:=1314) (window (cap:=146000) (l:=131972) (n:=657) clean got131972)
    (union (l:=132629) (n:=657) (j:=133286) (t:=657) (window (cap:=146000) (l:=132629) (n:=657) clean got132629)
    (window (cap:=146000) (l:=133286) (n:=657) clean got133286) (by decide)) (by decide)) (by decide))
    (union (l:=133943) (n:=1971) (j:=135914) (t:=1971) (union (l:=133943) (n:=657) (j:=134600) (t:=1314) (window (cap:=146000) (l:=133943) (n:=657) clean got133943)
    (union (l:=134600) (n:=657) (j:=135257) (t:=657) (window (cap:=146000) (l:=134600) (n:=657) clean got134600)
    (window (cap:=146000) (l:=135257) (n:=657) clean got135257) (by decide)) (by decide))
    (union (l:=135914) (n:=657) (j:=136571) (t:=1314) (window (cap:=146000) (l:=135914) (n:=657) clean got135914)
    (union (l:=136571) (n:=657) (j:=137228) (t:=657) (window (cap:=146000) (l:=136571) (n:=657) clean got136571)
    (window (cap:=146000) (l:=137228) (n:=657) clean got137228) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=137885) (n:=3942) (j:=141827) (t:=4174) (union (l:=137885) (n:=1971) (j:=139856) (t:=1971) (union (l:=137885) (n:=657) (j:=138542) (t:=1314) (window (cap:=146000) (l:=137885) (n:=657) clean got137885)
    (union (l:=138542) (n:=657) (j:=139199) (t:=657) (window (cap:=146000) (l:=138542) (n:=657) clean got138542)
    (window (cap:=146000) (l:=139199) (n:=657) clean got139199) (by decide)) (by decide))
    (union (l:=139856) (n:=657) (j:=140513) (t:=1314) (window (cap:=146000) (l:=139856) (n:=657) clean got139856)
    (union (l:=140513) (n:=657) (j:=141170) (t:=657) (window (cap:=146000) (l:=140513) (n:=657) clean got140513)
    (window (cap:=146000) (l:=141170) (n:=657) clean got141170) (by decide)) (by decide)) (by decide))
    (union (l:=141827) (n:=1971) (j:=143798) (t:=2203) (union (l:=141827) (n:=657) (j:=142484) (t:=1314) (window (cap:=146000) (l:=141827) (n:=657) clean got141827)
    (union (l:=142484) (n:=657) (j:=143141) (t:=657) (window (cap:=146000) (l:=142484) (n:=657) clean got142484)
    (window (cap:=146000) (l:=143141) (n:=657) clean got143141) (by decide)) (by decide))
    (union (l:=143798) (n:=1314) (j:=145112) (t:=889) (union (l:=143798) (n:=657) (j:=144455) (t:=657) (window (cap:=146000) (l:=143798) (n:=657) clean got143798)
    (window (cap:=146000) (l:=144455) (n:=657) clean got144455) (by decide))
    (union (l:=145112) (n:=657) (j:=145769) (t:=232) (window (cap:=146000) (l:=145112) (n:=657) clean got145112)
    (window (cap:=146000) (l:=145769) (n:=232) clean got145769) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk130001
