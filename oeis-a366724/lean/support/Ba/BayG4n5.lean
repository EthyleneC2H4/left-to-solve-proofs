import BayData4
namespace A366724.Bay

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n5s0 : test 360000 4 (-5) hits4 mods4 (-751) 440=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n5s1 : test 360000 4 (-5) hits4 mods4 (-311) 429=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n5s2 : test 360000 4 (-5) hits4 mods4 118 429=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range4n5s3 : test 360000 4 (-5) hits4 mods4 547 205=true := by decide +kernel

end A366724.Bay
#print axioms A366724.Bay.range4n5s0
#print axioms A366724.Bay.range4n5s1
#print axioms A366724.Bay.range4n5s2
#print axioms A366724.Bay.range4n5s3
