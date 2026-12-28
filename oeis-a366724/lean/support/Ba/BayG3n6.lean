import BayData3
namespace A366724.Bay

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range3n6s0 : test 297200 3 (-6) hits3 mods3 (-620) 413=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range3n6s1 : test 297200 3 (-6) hits3 mods3 (-207) 414=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range3n6s2 : test 297200 3 (-6) hits3 mods3 207 414=true := by decide +kernel

end A366724.Bay
#print axioms A366724.Bay.range3n6s0
#print axioms A366724.Bay.range3n6s1
#print axioms A366724.Bay.range3n6s2
