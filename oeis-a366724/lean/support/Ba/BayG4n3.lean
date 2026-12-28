import BayData4
namespace A366724.Bay

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n3s0 : test 360000 4 (-3) hits4 mods4 (-751) 440=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n3s1 : test 360000 4 (-3) hits4 mods4 (-311) 407=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n3s2 : test 360000 4 (-3) hits4 mods4 96 396=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n3s3 : test 360000 4 (-3) hits4 mods4 492 260=true := by decide +kernel

end A366724.Bay
#print axioms A366724.Bay.range4n3s0
#print axioms A366724.Bay.range4n3s1
#print axioms A366724.Bay.range4n3s2
#print axioms A366724.Bay.range4n3s3
