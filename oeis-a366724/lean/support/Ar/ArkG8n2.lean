import ArkData8
namespace A366724.Ark

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range8n2s0 : test 254000 8 (-2) hits8 mods8 (-636) 636=true := by decide +kernel

set_option maxHeartbeats 70000000 in
set_option maxRecDepth 90000 in
theorem range8n2s1 : test 254000 8 (-2) hits8 mods8 0 637=true := by decide +kernel

end A366724.Ark
#print axioms A366724.Ark.range8n2s0
#print axioms A366724.Ark.range8n2s1
