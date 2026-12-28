import ArkData24
namespace A366724.Ark

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range24n3s0 : test 528400 24 (-3) hits24 mods24 (-1322) 881=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range24n3s1 : test 528400 24 (-3) hits24 mods24 (-441) 882=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range24n3s2 : test 528400 24 (-3) hits24 mods24 441 882=true := by decide +kernel

end A366724.Ark
#print axioms A366724.Ark.range24n3s0
#print axioms A366724.Ark.range24n3s1
#print axioms A366724.Ark.range24n3s2
