import DeepGood
import DeepCases
namespace A366724.Deep

set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got746743 : cover rest 253257 746743 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got747122 : cover rest 253257 747122 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got747501 : cover rest 253257 747501 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got747880 : cover rest 253257 747880 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got748259 : cover rest 253257 748259 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got748638 : cover rest 253257 748638 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got749017 : cover rest 253257 749017 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got749396 : cover rest 253257 749396 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got749775 : cover rest 253257 749775 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got750154 : cover rest 253257 750154 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got750533 : cover rest 253257 750533 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got750912 : cover rest 253257 750912 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got751291 : cover rest 253257 751291 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got751670 : cover rest 253257 751670 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got752049 : cover rest 253257 752049 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got752428 : cover rest 253257 752428 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got752807 : cover rest 253257 752807 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got753186 : cover rest 253257 753186 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got753565 : cover rest 253257 753565 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got753944 : cover rest 253257 753944 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got754323 : cover rest 253257 754323 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got754702 : cover rest 253257 754702 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got755081 : cover rest 253257 755081 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got755460 : cover rest 253257 755460 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got755839 : cover rest 253257 755839 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got756218 : cover rest 253257 756218 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got756597 : cover rest 253257 756597 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got756976 : cover rest 253257 756976 379=true := by decide +kernel
set_option maxHeartbeats 22000000 in
set_option maxRecDepth 16000 in
theorem got757355 : cover rest 253257 757355 49=true := by decide +kernel

theorem chunk746743 : Safe 746743 10661 :=
  (union (l:=746743) (n:=5306) (j:=752049) (t:=5355) (union (l:=746743) (n:=2653) (j:=749396) (t:=2653) (union (l:=746743) (n:=1137) (j:=747880) (t:=1516) (union (l:=746743) (n:=379) (j:=747122) (t:=758) (window (cap:=253257) (l:=746743) (n:=379) clean got746743)
    (union (l:=747122) (n:=379) (j:=747501) (t:=379) (window (cap:=253257) (l:=747122) (n:=379) clean got747122)
    (window (cap:=253257) (l:=747501) (n:=379) clean got747501) (by decide)) (by decide))
    (union (l:=747880) (n:=758) (j:=748638) (t:=758) (union (l:=747880) (n:=379) (j:=748259) (t:=379) (window (cap:=253257) (l:=747880) (n:=379) clean got747880)
    (window (cap:=253257) (l:=748259) (n:=379) clean got748259) (by decide))
    (union (l:=748638) (n:=379) (j:=749017) (t:=379) (window (cap:=253257) (l:=748638) (n:=379) clean got748638)
    (window (cap:=253257) (l:=749017) (n:=379) clean got749017) (by decide)) (by decide)) (by decide))
    (union (l:=749396) (n:=1137) (j:=750533) (t:=1516) (union (l:=749396) (n:=379) (j:=749775) (t:=758) (window (cap:=253257) (l:=749396) (n:=379) clean got749396)
    (union (l:=749775) (n:=379) (j:=750154) (t:=379) (window (cap:=253257) (l:=749775) (n:=379) clean got749775)
    (window (cap:=253257) (l:=750154) (n:=379) clean got750154) (by decide)) (by decide))
    (union (l:=750533) (n:=758) (j:=751291) (t:=758) (union (l:=750533) (n:=379) (j:=750912) (t:=379) (window (cap:=253257) (l:=750533) (n:=379) clean got750533)
    (window (cap:=253257) (l:=750912) (n:=379) clean got750912) (by decide))
    (union (l:=751291) (n:=379) (j:=751670) (t:=379) (window (cap:=253257) (l:=751291) (n:=379) clean got751291)
    (window (cap:=253257) (l:=751670) (n:=379) clean got751670) (by decide)) (by decide)) (by decide)) (by decide))
    (union (l:=752049) (n:=2653) (j:=754702) (t:=2702) (union (l:=752049) (n:=1137) (j:=753186) (t:=1516) (union (l:=752049) (n:=379) (j:=752428) (t:=758) (window (cap:=253257) (l:=752049) (n:=379) clean got752049)
    (union (l:=752428) (n:=379) (j:=752807) (t:=379) (window (cap:=253257) (l:=752428) (n:=379) clean got752428)
    (window (cap:=253257) (l:=752807) (n:=379) clean got752807) (by decide)) (by decide))
    (union (l:=753186) (n:=758) (j:=753944) (t:=758) (union (l:=753186) (n:=379) (j:=753565) (t:=379) (window (cap:=253257) (l:=753186) (n:=379) clean got753186)
    (window (cap:=253257) (l:=753565) (n:=379) clean got753565) (by decide))
    (union (l:=753944) (n:=379) (j:=754323) (t:=379) (window (cap:=253257) (l:=753944) (n:=379) clean got753944)
    (window (cap:=253257) (l:=754323) (n:=379) clean got754323) (by decide)) (by decide)) (by decide))
    (union (l:=754702) (n:=1516) (j:=756218) (t:=1186) (union (l:=754702) (n:=758) (j:=755460) (t:=758) (union (l:=754702) (n:=379) (j:=755081) (t:=379) (window (cap:=253257) (l:=754702) (n:=379) clean got754702)
    (window (cap:=253257) (l:=755081) (n:=379) clean got755081) (by decide))
    (union (l:=755460) (n:=379) (j:=755839) (t:=379) (window (cap:=253257) (l:=755460) (n:=379) clean got755460)
    (window (cap:=253257) (l:=755839) (n:=379) clean got755839) (by decide)) (by decide))
    (union (l:=756218) (n:=758) (j:=756976) (t:=428) (union (l:=756218) (n:=379) (j:=756597) (t:=379) (window (cap:=253257) (l:=756218) (n:=379) clean got756218)
    (window (cap:=253257) (l:=756597) (n:=379) clean got756597) (by decide))
    (union (l:=756976) (n:=379) (j:=757355) (t:=49) (window (cap:=253257) (l:=756976) (n:=379) clean got756976)
    (window (cap:=253257) (l:=757355) (n:=49) clean got757355) (by decide)) (by decide)) (by decide)) (by decide)) (by decide))

end A366724.Deep
#print axioms A366724.Deep.chunk746743
