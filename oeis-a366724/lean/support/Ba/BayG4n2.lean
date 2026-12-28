import BayData4
namespace A366724.Bay

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n2s0 : test 360000 4 (-2) hits4 mods4 (-751) 440=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n2s1 : test 360000 4 (-2) hits4 mods4 (-311) 378=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n2s2 : test 360000 4 (-2) hits4 mods4 67 341=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n2s3 : test 360000 4 (-2) hits4 mods4 408 344=true := by decide +kernel

end A366724.Bay
#print axioms A366724.Bay.range4n2s0
#print axioms A366724.Bay.range4n2s1
#print axioms A366724.Bay.range4n2s2
#print axioms A366724.Bay.range4n2s3
