import CairnEngine
namespace A366724.Cairn

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at35 : To 35 := step 0 35 first (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at70 : To 70 := step 35 35 at35 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at105 : To 105 := step 70 35 at70 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at140 : To 140 := step 105 35 at105 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at175 : To 175 := step 140 35 at140 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at210 : To 210 := step 175 35 at175 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at245 : To 245 := step 210 35 at210 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at280 : To 280 := step 245 35 at245 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at315 : To 315 := step 280 35 at280 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at350 : To 350 := step 315 35 at315 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at385 : To 385 := step 350 35 at350 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at420 : To 420 := step 385 35 at385 (by decide +kernel)

set_option maxHeartbeats 4300000 in
set_option maxRecDepth 44000 in
theorem at445 : To 445 := step 420 25 at420 (by decide +kernel)

end A366724.Cairn
#print axioms A366724.Cairn.at445

