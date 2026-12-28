import CairnTo2500
namespace A366724.Cairn

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2512 : To 2512 := step 2500 12 at2500 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2524 : To 2524 := step 2512 12 at2512 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2536 : To 2536 := step 2524 12 at2524 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2548 : To 2548 := step 2536 12 at2536 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2560 : To 2560 := step 2548 12 at2548 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2572 : To 2572 := step 2560 12 at2560 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2584 : To 2584 := step 2572 12 at2572 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2596 : To 2596 := step 2584 12 at2584 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2608 : To 2608 := step 2596 12 at2596 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2620 : To 2620 := step 2608 12 at2608 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2632 : To 2632 := step 2620 12 at2620 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2644 : To 2644 := step 2632 12 at2632 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2656 : To 2656 := step 2644 12 at2644 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2668 : To 2668 := step 2656 12 at2656 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2680 : To 2680 := step 2668 12 at2668 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2692 : To 2692 := step 2680 12 at2680 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2704 : To 2704 := step 2692 12 at2692 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2716 : To 2716 := step 2704 12 at2704 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2728 : To 2728 := step 2716 12 at2716 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at2731 : To 2731 := step 2728 3 at2728 (by decide +kernel)

theorem certified : Known 2730 := fun i h ↦ at2731 i (Nat.lt_succ_of_le h)
end A366724.Cairn
#print axioms A366724.Cairn.certified

