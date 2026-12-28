import ArkData5
namespace A366724.Ark

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range5n12s0 : test 185700 5 (-12) hits5 mods5 (-465) 465=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range5n12s1 : test 185700 5 (-12) hits5 mods5 0 466=true := by decide +kernel

end A366724.Ark
#print axioms A366724.Ark.range5n12s0
#print axioms A366724.Ark.range5n12s1
