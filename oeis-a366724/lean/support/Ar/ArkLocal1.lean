import ArkLocal
import ArkData1
namespace A366724.Ark
set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
theorem ruled1 : hits1.all (denied 1)=true := by decide +kernel
end A366724.Ark
#print axioms A366724.Ark.ruled1
