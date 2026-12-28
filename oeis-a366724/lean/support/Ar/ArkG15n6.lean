import ArkData15
namespace A366724.Ark

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range15n6s0 : test 386200 15 (-6) hits15 mods15 (-966) 644=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range15n6s1 : test 386200 15 (-6) hits15 mods15 (-322) 644=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range15n6s2 : test 386200 15 (-6) hits15 mods15 322 645=true := by decide +kernel

end A366724.Ark
#print axioms A366724.Ark.range15n6s0
#print axioms A366724.Ark.range15n6s1
#print axioms A366724.Ark.range15n6s2
