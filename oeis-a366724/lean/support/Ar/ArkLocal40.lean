import ArkLocal
import ArkData40
namespace A366724.Ark
set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
theorem ruled40 : hits40.all (denied 40)=true := by decide +kernel
end A366724.Ark
#print axioms A366724.Ark.ruled40
