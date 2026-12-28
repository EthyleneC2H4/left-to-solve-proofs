import ArkLocal
import ArkData5
namespace A366724.Ark
set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
theorem ruled5 : hits5.all (denied 5)=true := by decide +kernel
end A366724.Ark
#print axioms A366724.Ark.ruled5
