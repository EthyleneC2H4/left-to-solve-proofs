import BayData3
namespace A366724.Bay

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range3a9s0 : test 297200 3 9 hits3 mods3 (-620) 440=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range3a9s1 : test 297200 3 9 hits3 mods3 (-180) 440=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range3a9s2 : test 297200 3 9 hits3 mods3 260 361=true := by decide +kernel

end A366724.Bay
#print axioms A366724.Bay.range3a9s0
#print axioms A366724.Bay.range3a9s1
#print axioms A366724.Bay.range3a9s2
