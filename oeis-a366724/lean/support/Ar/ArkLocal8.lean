import ArkLocal
import ArkData8
namespace A366724.Ark
set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
theorem ruled8 : hits8.all (denied 8)=true := by decide +kernel
end A366724.Ark
#print axioms A366724.Ark.ruled8
