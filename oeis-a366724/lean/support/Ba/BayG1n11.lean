import BayData1
namespace A366724.Bay

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range1n11s0 : test 142900 1 (-11) hits1 mods1 (-298) 298=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range1n11s1 : test 142900 1 (-11) hits1 mods1 0 299=true := by decide +kernel

end A366724.Bay
#print axioms A366724.Bay.range1n11s0
#print axioms A366724.Bay.range1n11s1
