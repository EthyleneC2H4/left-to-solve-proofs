import ArkLocal
import ArkData3
namespace A366724.Ark
set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
theorem ruled3 : hits3.all (denied 3)=true := by decide +kernel
end A366724.Ark
#print axioms A366724.Ark.ruled3
