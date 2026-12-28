import BayData4
namespace A366724.Bay

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n1s0 : test 360000 4 (-1) hits4 mods4 (-751) 440=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n1s1 : test 360000 4 (-1) hits4 mods4 (-311) 437=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n1s2 : test 360000 4 (-1) hits4 mods4 126 418=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n1s3 : test 360000 4 (-1) hits4 mods4 544 208=true := by decide +kernel

end A366724.Bay
#print axioms A366724.Bay.range4n1s0
#print axioms A366724.Bay.range4n1s1
#print axioms A366724.Bay.range4n1s2
#print axioms A366724.Bay.range4n1s3
