import ArkLocal
import ArkData120
namespace A366724.Ark
set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
theorem ruled120 : hits120.all (denied 120)=true := by decide +kernel
end A366724.Ark
#print axioms A366724.Ark.ruled120
