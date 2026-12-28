import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got252192 : cover rest 262528 252192 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got252557 : cover rest 262528 252557 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got252922 : cover rest 262528 252922 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got253287 : cover rest 262528 253287 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got253652 : cover rest 262528 253652 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got254017 : cover rest 262528 254017 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got254382 : cover rest 262528 254382 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got254747 : cover rest 262528 254747 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got255112 : cover rest 262528 255112 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got255477 : cover rest 262528 255477 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got255842 : cover rest 262528 255842 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got256207 : cover rest 262528 256207 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got256572 : cover rest 262528 256572 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got256937 : cover rest 262528 256937 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got257302 : cover rest 262528 257302 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got257667 : cover rest 262528 257667 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got258032 : cover rest 262528 258032 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got258397 : cover rest 262528 258397 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got258762 : cover rest 262528 258762 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got259127 : cover rest 262528 259127 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got259492 : cover rest 262528 259492 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got259857 : cover rest 262528 259857 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got260222 : cover rest 262528 260222 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got260587 : cover rest 262528 260587 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got260952 : cover rest 262528 260952 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got261317 : cover rest 262528 261317 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got261682 : cover rest 262528 261682 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got262047 : cover rest 262528 262047 365=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got262412 : cover rest 262528 262412 117=true := by decide +kernel

theorem chunk252192 : Safe 252192 10337 :=
  (union (l:=252192) (n:=5110) (j:=257302) (t:=5227) (union (l:=252192) (n:=2555) (j:=254747) (t:=2555) (union (l:=252192) (n:=1095) (j:=253287) (t:=1460) (union (l:=252192) (n:=365) (j:=252557) (t:=730) (window (cap:=262528) (l:=252192) (n:=365) clean got252192)
    (union (l:=252557) (n:=365) (j:=252922) (t:=365) (window (cap:=262528) (l:=252557) (n:=365) clean got252557)
    (window (cap:=262528) (l:=252922) (n:=365) clean got252922) (by decide)) (by decide))
    (union (l:=253287) (n:=730) (j:=254017) (t:=730) (union (l:=253287) (n:=365) (j:=253652) (t:=365) (window (cap:=262528) (l:=253287) (n:=365) clean got253287)
    (window (cap:=262528) (l:=253652) (n:=365) clean got253652) (by decide))
    (union (l:=254017) (n:=365) (j:=254382) (t:=365) (window (cap:=262528) (l:=254017) (n:=365) clean got254017)
    (window (cap:=262528) (l:=254382) (n:=365) clean got254382) (by decide)) (by decide)) (by decide))
    (union (l:=254747) (n:=1095) (j:=255842) (t:=1460) (union (l:=254747) (n:=365) (j:=255112) (t:=730) (window (cap:=262528) (l:=254747) (n:=365) clean got254747)
    (union (l:=255112) (n:=365) (j:=255477) (t:=365) (window (cap:=262528) (l:=255112) (n:=365) clean got255112)
    (window (cap:=262528) (l:=255477) (n:=365) clean got255477) (by decide)) (by decide))
    (union (l:=255842) (n:=730) (j:=256572) (t:=730) (union (l:=255842) (n:=365) (j:=256207) (t:=365) (window (cap:=262528) (l:=255842) (n:=365) clean got255842)
    (window (cap:=262528) (l:=256207) (n:=365) clean got256207) (by decide))
    (union (l:=256572) (n:=365) (j:=256937) (t:=365) (window (cap:=262528) (l:=256572) (n:=365) clean got256572)
    (window (cap:=262528) (l:=256937) (n:=365) clean got256937) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=257302) (n:=2555) (j:=259857) (t:=2672) (union (l:=257302) (n:=1095) (j:=258397) (t:=1460) (union (l:=257302) (n:=365) (j:=257667) (t:=730) (window (cap:=262528) (l:=257302) (n:=365) clean got257302)
    (union (l:=257667) (n:=365) (j:=258032) (t:=365) (window (cap:=262528) (l:=257667) (n:=365) clean got257667)
    (window (cap:=262528) (l:=258032) (n:=365) clean got258032) (by decide)) (by decide))
    (union (l:=258397) (n:=730) (j:=259127) (t:=730) (union (l:=258397) (n:=365) (j:=258762) (t:=365) (window (cap:=262528) (l:=258397) (n:=365) clean got258397)
    (window (cap:=262528) (l:=258762) (n:=365) clean got258762) (by decide))
    (union (l:=259127) (n:=365) (j:=259492) (t:=365) (window (cap:=262528) (l:=259127) (n:=365) clean got259127)
    (window (cap:=262528) (l:=259492) (n:=365) clean got259492) (by decide)) (by decide)) (by decide))
    (union (l:=259857) (n:=1460) (j:=261317) (t:=1212) (union (l:=259857) (n:=730) (j:=260587) (t:=730) (union (l:=259857) (n:=365) (j:=260222) (t:=365) (window (cap:=262528) (l:=259857) (n:=365) clean got259857)
    (window (cap:=262528) (l:=260222) (n:=365) clean got260222) (by decide))
    (union (l:=260587) (n:=365) (j:=260952) (t:=365) (window (cap:=262528) (l:=260587) (n:=365) clean got260587)
    (window (cap:=262528) (l:=260952) (n:=365) clean got260952) (by decide)) (by decide))
    (union (l:=261317) (n:=730) (j:=262047) (t:=482) (union (l:=261317) (n:=365) (j:=261682) (t:=365) (window (cap:=262528) (l:=261317) (n:=365) clean got261317)
    (window (cap:=262528) (l:=261682) (n:=365) clean got261682) (by decide))
    (union (l:=262047) (n:=365) (j:=262412) (t:=117) (window (cap:=262528) (l:=262047) (n:=365) clean got262047)
    (window (cap:=262528) (l:=262412) (n:=117) clean got262412) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk252192
